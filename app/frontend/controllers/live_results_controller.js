import { Controller } from "@hotwired/stimulus";

// Тестовая страница онлайн-результатов гонки.
// Читает снимок данных с внешнего API трансляции (см. readme.txt в корне проекта)
// и периодически обновляет таблицы результатов / кругов.
export default class extends Controller {
  static targets = [
    "title",
    "meta",
    "clock",
    "cats",
    "modeResults",
    "modeLaps",
    "updated",
    "content",
  ];

  static values = {
    server: String,
    key: String,
    refresh: { type: Number, default: 5000 },
  };

  connect() {
    this.state = null;
    this.curCat = null;
    this.mode = "results";
    this.refreshMs = Math.max(2000, this.refreshValue || 5000);

    this.poll = this.poll.bind(this);
    this.poll();
    this.timer = setInterval(this.poll, this.refreshMs);
  }

  disconnect() {
    if (this.timer) clearInterval(this.timer);
  }

  showResults() {
    this.mode = "results";
    this.renderAll();
  }

  showLaps() {
    this.mode = "laps";
    this.renderAll();
  }

  selectCategory(event) {
    this.curCat = Number(event.currentTarget.dataset.catId);
    this.renderAll();
  }

  poll() {
    if (!this.keyValue) {
      this.contentTarget.innerHTML =
        '<div class="p-6 text-red-700">Не указан ключ трансляции (key). Добавьте LIVE_API_KEY в .env или передайте ?key=… в адресе.</div>';
      return;
    }
    if (!this.serverValue) {
      this.contentTarget.innerHTML =
        '<div class="p-6 text-red-700">Не указан адрес сервера трансляции (server). Добавьте LIVE_API_SERVER в .env или передайте ?server=… в адресе.</div>';
      return;
    }

    const url = `${this.serverValue}/api/v1/live/${encodeURIComponent(this.keyValue)}`;
    fetch(url, { cache: "no-store" })
      .then((r) => {
        if (!r.ok) throw new Error(`HTTP ${r.status}`);
        return r.json();
      })
      .then((data) => {
        this.state = data;
        this.renderAll();
      })
      .catch((e) => {
        this.contentTarget.innerHTML = `<div class="p-6 text-red-700">Нет связи с сервером трансляции: ${this.esc(e.message)}</div>`;
      });
  }

  // --- рендер ---

  renderAll() {
    if (!this.state || !this.state.ready) {
      this.contentTarget.innerHTML =
        '<div class="p-6 text-gray-500">Данные ещё не поступали на сервер трансляции. Ожидание…</div>';
      return;
    }

    this.renderHeader();
    this.renderCats();

    const cat = this.currentCategory();
    this.curCat = cat ? cat.id : null;

    this.contentTarget.innerHTML =
      this.mode === "laps" ? this.renderLaps(cat) : this.renderResults(cat);

    if (this.hasModeResultsTarget) {
      this.modeResultsTarget.classList.toggle(
        "bg-red-900",
        this.mode === "results",
      );
      this.modeResultsTarget.classList.toggle(
        "text-white",
        this.mode === "results",
      );
    }
    if (this.hasModeLapsTarget) {
      this.modeLapsTarget.classList.toggle("bg-red-900", this.mode === "laps");
      this.modeLapsTarget.classList.toggle("text-white", this.mode === "laps");
    }
  }

  renderHeader() {
    const e = this.state.event || {};
    if (this.hasTitleTarget) {
      this.titleTarget.textContent = e.title || e.name || "Онлайн-результаты";
    }
    if (this.hasMetaTarget) {
      const bits = [];
      if (e.organization) bits.push(e.organization);
      if (e.location) bits.push(e.location);
      if (e.date) bits.push(e.date);
      if (e.weather_conditions || e.weather_temp) {
        bits.push(
          `Погода: ${[e.weather_conditions, e.weather_temp].filter(Boolean).join(", ")}`,
        );
      }
      if (e.lap_length_km) bits.push(`Длина круга: ${e.lap_length_km} км`);
      if (e.participants_count != null) {
        bits.push(`Участников: ${e.participants_count}`);
      }
      this.metaTarget.textContent = bits.join(" · ");
    }
    if (this.hasClockTarget) {
      this.clockTarget.textContent = e.race_time_display || "";
    }
    if (this.hasUpdatedTarget) {
      this.updatedTarget.textContent = this.state.received_at
        ? `Обновлено: ${new Date(this.state.received_at).toLocaleString()}`
        : "";
    }
  }

  renderCats() {
    if (!this.hasCatsTarget) return;
    const cats = this.state.categories || [];
    this.catsTarget.innerHTML = cats
      .map((c) => {
        const active = c.id === this.curCat;
        return `<button type="button" data-action="click->live-results#selectCategory" data-cat-id="${c.id}"
          class="px-3 py-1.5 rounded-lg text-sm border transition ${
            active
              ? "bg-red-900 text-white border-red-900"
              : "bg-white text-gray-700 border-gray-200 hover:border-red-900"
          }">${this.esc(c.name)}${c.is_summary ? " [сводная]" : ""}</button>`;
      })
      .join("");
  }

  currentCategory() {
    const list = this.state.categories || [];
    return (
      list.find((c) => c.id === this.curCat) || list[0] || null
    );
  }

  renderResults(cat) {
    if (!cat) return '<div class="p-6 text-gray-500">Нет групп</div>';
    const rows = (cat.results || [])
      .map((r) => {
        const cls = this.statusClass(r.status);
        const gap =
          r.gap_seconds == null
            ? ""
            : r.gap_seconds <= 0.000001
              ? "—"
              : `+${this.fmtGap(r.gap_seconds, r.total_display)}`;
        return `<tr class="${cls} border-b border-gray-100">
          <td class="px-3 py-2 font-semibold">${this.esc(r.place == null ? "" : r.place)}</td>
          <td class="px-3 py-2">${this.esc(r.bib || "")}</td>
          <td class="px-3 py-2">${this.esc(r.name)}</td>
          <td class="px-3 py-2 opacity-70">${this.esc(r.team === "-" ? "" : r.team)}</td>
          <td class="px-3 py-2 opacity-70">${this.esc(r.city)}</td>
          <td class="px-3 py-2 text-right tabular-nums font-semibold">${this.esc(r.total_display || "")}</td>
          <td class="px-3 py-2 text-right tabular-nums">${gap}</td>
          <td class="px-3 py-2">${this.esc(r.status_text || r.status)}</td>
        </tr>`;
      })
      .join("");
    return `<table class="w-full text-sm">
      <thead class="bg-gray-50 text-left uppercase text-xs tracking-wide text-gray-500">
        <tr>
          <th class="px-3 py-3">Место</th><th class="px-3 py-3">№</th><th class="px-3 py-3">ФИО</th>
          <th class="px-3 py-3">Команда</th><th class="px-3 py-3">Город</th>
          <th class="px-3 py-3 text-right">Итог</th><th class="px-3 py-3 text-right">Отставание</th>
          <th class="px-3 py-3">Статус</th>
        </tr>
      </thead>
      <tbody>${rows}</tbody>
    </table>`;
  }

  renderLaps(cat) {
    if (!cat) return '<div class="p-6 text-gray-500">Нет групп</div>';
    const rows = cat.lap_table || [];
    let maxLaps = 0;
    rows.forEach((r) => {
      maxLaps = Math.max(maxLaps, (r.laps || []).length);
    });

    let head = `<th class="px-3 py-3">Место</th><th class="px-3 py-3">№</th><th class="px-3 py-3">ФИО</th>
      <th class="px-3 py-3">Команда</th><th class="px-3 py-3">Статус</th>`;
    for (let i = 1; i <= maxLaps; i++) {
      head += `<th class="px-3 py-3 text-right">Круг ${i}</th>`;
    }
    head += `<th class="px-3 py-3 text-right">Итог</th>`;

    const body = rows
      .map((r) => {
        const cls = this.statusClass(r.status);
        const resultRow = (cat.results || []).find(
          (x) => x.bib === r.bib && x.name === r.name,
        );
        let cells = `<td class="px-3 py-2">${this.esc(r.place == null ? "" : r.place)}</td>
          <td class="px-3 py-2">${this.esc(r.bib || "")}</td>
          <td class="px-3 py-2">${this.esc(r.name)}</td>
          <td class="px-3 py-2 opacity-70">${this.esc(r.team === "-" ? "" : r.team)}</td>
          <td class="px-3 py-2">${this.esc(r.status_text || r.status)}</td>`;
        for (let j = 0; j < maxLaps; j++) {
          const lap = (r.laps || [])[j];
          if (lap) {
            cells += `<td class="px-3 py-2 text-right tabular-nums">
              <span class="block">${this.esc(lap.lap_time_display)}${lap.is_extra ? " ⚠" : ""}</span>
              <span class="block text-xs text-gray-400">${lap.place != null ? `место ${lap.place}` : ""}</span>
            </td>`;
          } else {
            cells += `<td class="px-3 py-2"></td>`;
          }
        }
        cells += `<td class="px-3 py-2 text-right tabular-nums font-semibold">${this.esc((resultRow || {}).total_display || "")}</td>`;
        return `<tr class="${cls} border-b border-gray-100">${cells}</tr>`;
      })
      .join("");

    return `<table class="w-full text-sm">
      <thead class="bg-gray-50 text-left uppercase text-xs tracking-wide text-gray-500"><tr>${head}</tr></thead>
      <tbody>${body}</tbody>
    </table>`;
  }

  statusClass(status) {
    if (status === "FINISHED") return "";
    if (status === "EXTRA_LAP") return "text-red-700";
    if (status === "DNF") return "text-red-600";
    return "text-gray-400";
  }

  fmtGap(gapSec, totalDisplay) {
    const match = totalDisplay && /[.,](\d+)$/.exec(totalDisplay);
    const hundredths = match ? match[1].length : 2;
    const scale = Math.pow(10, hundredths);
    const t = Math.round(Math.abs(gapSec) * scale);
    const h = Math.floor(t / (3600 * scale));
    const m = Math.floor((t % (3600 * scale)) / (60 * scale));
    const s = (t % (60 * scale)) / scale;
    const ss = s
      .toFixed(hundredths)
      .padStart(hundredths ? 3 + hundredths : 2, "0");
    return `${String(h).padStart(2, "0")}:${String(m).padStart(2, "0")}:${ss.replace(".", ",")}`;
  }

  esc(v) {
    return String(v == null ? "" : v).replace(
      /[&<>"']/g,
      (c) =>
        ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[
          c
        ],
    );
  }
}
