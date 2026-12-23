import { Controller } from "@hotwired/stimulus";

// Онлайн-результаты гонки.
// Читает снимок данных с внешнего API трансляции (см. readme.txt в корне проекта)
// и периодически обновляет таблицы результатов / кругов.
// Каждое обновление анимирует перестановки мест (FLIP) и подсвечивает,
// кто поднялся/опустился в протоколе.
export default class extends Controller {
  static targets = [
    "title",
    "meta",
    "clock",
    "cats",
    "modeSwitch",
    "modeSlider",
    "modeResults",
    "modeLaps",
    "updated",
    "updatedMobile",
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
    this.placesHistory = {}; // catId -> Map(bib -> place) с предыдущего опроса
    this.refreshMs = Math.max(2000, this.refreshValue || 5000);

    this.poll = this.poll.bind(this);
    this.poll();
    this.timer = setInterval(this.poll, this.refreshMs);

    this.onResize = this.renderModeSwitch.bind(this);
    window.addEventListener("resize", this.onResize);
  }

  disconnect() {
    if (this.timer) clearInterval(this.timer);
    if (this.onResize) window.removeEventListener("resize", this.onResize);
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
        '<div class="p-6 text-gray-400">Данные ещё не поступали на сервер трансляции. Ожидание…</div>';
      return;
    }

    this.renderHeader();
    this.renderCats();

    const cat = this.currentCategory();
    this.curCat = cat ? cat.id : null;

    // 1. запоминаем текущие позиции строк на экране (FLIP, шаг "First")
    const oldRects = this.captureRects();

    // 1б. запоминаем горизонтальный скролл таблицы (круги на мобильных),
    // иначе он сбрасывается в начало при каждой перерисовке
    const scrollState = this.captureScroll();

    // 2. считаем, кто поднялся/опустился с прошлого опроса
    const deltas = this.computeDeltas(cat);

    // 3. перерисовываем контент ("Last")
    this.contentTarget.innerHTML =
      this.mode === "laps"
        ? this.renderLaps(cat, deltas)
        : this.renderResults(cat, deltas);

    // 4. проигрываем анимацию перехода между старым и новым положением
    this.playFlip(oldRects, deltas);
    this.restoreScroll(scrollState);

    this.renderModeSwitch();

    const updatedText = this.state.received_at
      ? `Обновлено: ${new Date(this.state.received_at).toLocaleTimeString()}`
      : "";
    if (this.hasUpdatedTarget) this.updatedTarget.textContent = updatedText;
    if (this.hasUpdatedMobileTarget)
      this.updatedMobileTarget.textContent = updatedText;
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
  }

  renderModeSwitch() {
    if (
      this.hasModeSliderTarget &&
      this.hasModeResultsTarget &&
      this.hasModeLapsTarget
    ) {
      const active =
        this.mode === "laps" ? this.modeLapsTarget : this.modeResultsTarget;
      const switchEl = this.modeSwitchTarget;
      const switchRect = switchEl.getBoundingClientRect();
      const rect = active.getBoundingClientRect();
      this.modeSliderTarget.style.width = `${rect.width}px`;
      this.modeSliderTarget.style.transform = `translateX(${rect.left - switchRect.left}px)`;
    }
    if (this.hasModeResultsTarget) {
      this.modeResultsTarget.classList.toggle(
        "text-white",
        this.mode === "results",
      );
      this.modeResultsTarget.classList.toggle(
        "text-gray-500",
        this.mode !== "results",
      );
    }
    if (this.hasModeLapsTarget) {
      this.modeLapsTarget.classList.toggle("text-white", this.mode === "laps");
      this.modeLapsTarget.classList.toggle(
        "text-gray-500",
        this.mode !== "laps",
      );
    }
  }

  renderCats() {
    if (!this.hasCatsTarget) return;
    const cats = this.state.categories || [];
    this.catsTarget.innerHTML = cats
      .map((c) => {
        const active = c.id === this.curCat;
        return `<button type="button" data-action="click->live-results#selectCategory" data-cat-id="${c.id}"
          class="shrink-0 px-3 py-1.5 rounded-lg text-sm font-medium border transition-all duration-200 ${
            active
              ? "bg-red-800 text-white border-red-800 shadow-sm"
              : "bg-white text-gray-600 border-gray-200 hover:border-red-700/60 hover:text-red-800"
          }">${this.esc(c.name)}${c.is_summary ? " <span class=\"opacity-60\">· сводная</span>" : ""}</button>`;
      })
      .join("");
  }

  currentCategory() {
    const list = this.state.categories || [];
    return list.find((c) => c.id === this.curCat) || list[0] || null;
  }

  // --- FLIP-анимация перестановки мест ---

  captureScroll() {
    const els = this.contentTarget.querySelectorAll(".overflow-x-auto");
    return Array.from(els).map((el) => el.scrollLeft);
  }

  restoreScroll(scrollState) {
    const els = this.contentTarget.querySelectorAll(".overflow-x-auto");
    els.forEach((el, i) => {
      if (scrollState[i] != null) el.scrollLeft = scrollState[i];
    });
  }

  captureRects() {
    const rects = new Map();
    this.element.querySelectorAll("[data-bib]").forEach((el) => {
      const key = `${el.dataset.flipGroup || ""}:${el.dataset.bib}`;
      rects.set(key, el.getBoundingClientRect());
    });
    return rects;
  }

  playFlip(oldRects, deltas) {
    const rows = this.element.querySelectorAll("[data-bib]");
    rows.forEach((el) => {
      const key = `${el.dataset.flipGroup || ""}:${el.dataset.bib}`;
      const before = oldRects.get(key);
      if (!before) return;
      const after = el.getBoundingClientRect();
      const dy = before.top - after.top;
      if (Math.abs(dy) < 1) return;

      el.style.transition = "none";
      el.style.transform = `translateY(${dy}px)`;
      // форсируем перерасчёт стилей перед включением перехода
      void el.getBoundingClientRect();
      requestAnimationFrame(() => {
        el.style.transition =
          "transform 0.55s cubic-bezier(0.22, 1, 0.36, 1)";
        el.style.transform = "translateY(0)";
      });

      const d = deltas.get(el.dataset.bib);
      if (d) {
        el.classList.add(d > 0 ? "live-row--moved-up" : "live-row--moved-down");
        setTimeout(() => {
          el.classList.remove("live-row--moved-up", "live-row--moved-down");
        }, 1700);
      }
    });
  }

  computeDeltas(cat) {
    const deltas = new Map();
    if (!cat) return deltas;

    const history = this.placesHistory[cat.id] || new Map();
    const next = new Map();

    (cat.results || []).forEach((r) => {
      if (!r.bib || r.place == null) return;
      next.set(r.bib, r.place);
      const prev = history.get(r.bib);
      if (prev != null && prev !== r.place) {
        deltas.set(r.bib, prev - r.place); // > 0 — поднялся, < 0 — опустился
      }
    });

    this.placesHistory[cat.id] = next;
    return deltas;
  }

  deltaBadge(bib, deltas) {
    const d = deltas.get(bib);
    if (!d) return "";
    const up = d > 0;
    return `<span class="live-badge-delta ml-1.5 inline-flex items-center gap-0.5 text-[11px] font-bold ${up ? "text-green-400" : "text-red-400"}">
      ${up ? "▲" : "▼"}${Math.abs(d)}
    </span>`;
  }

  medal(place) {
    if (place === 1) return "🥇";
    if (place === 2) return "🥈";
    if (place === 3) return "🥉";
    return "";
  }

  podiumClass(place) {
    if (place === 1) return "live-podium-1";
    if (place === 2) return "live-podium-2";
    if (place === 3) return "live-podium-3";
    return "";
  }

  // --- таблица результатов ---

  renderResults(cat, deltas) {
    if (!cat)
      return '<div class="p-6 text-gray-400">Нет групп</div>';

    const rows = cat.results || [];

    const tableRows = rows
      .map((r) => {
        const gap =
          r.gap_seconds == null
            ? ""
            : r.gap_seconds <= 0.000001
              ? "—"
              : `+${this.fmtGap(r.gap_seconds, r.total_display)}`;
        return `<tr data-bib="${this.escAttr(r.bib)}" data-flip-group="results-table"
            class="live-row border-b border-gray-100 hover:bg-gray-50 ${this.podiumClass(r.place)}">
          <td class="px-3 py-3 font-bold text-gray-900 whitespace-nowrap">
            ${this.medal(r.place)} ${this.esc(r.place == null ? "" : r.place)}
            ${this.deltaBadge(r.bib, deltas)}
          </td>
          <td class="px-3 py-3 text-gray-500 tabular-nums">${this.esc(r.bib || "")}</td>
          <td class="px-3 py-3 text-gray-900 font-medium">${this.esc(r.name)}</td>
          <td class="px-3 py-3 text-gray-500">${this.esc(r.team === "-" ? "" : r.team)}</td>
          <td class="px-3 py-3 text-gray-500">${this.esc(r.city)}</td>
          <td class="px-3 py-3 text-right tabular-nums font-bold text-gray-900">${this.esc(r.total_display || "")}</td>
          <td class="px-3 py-3 text-right tabular-nums font-mono text-red-800">${gap}</td>
          <td class="px-3 py-3">${this.statusBadge(r.status, r.status_text)}</td>
        </tr>`;
      })
      .join("");

    const cards = rows
      .map((r) => {
        const gap =
          r.gap_seconds == null
            ? ""
            : r.gap_seconds <= 0.000001
              ? "лидер"
              : `+${this.fmtGap(r.gap_seconds, r.total_display)}`;
        return `<div data-bib="${this.escAttr(r.bib)}" data-flip-group="results-cards"
            class="live-row rounded-xl border border-gray-200 bg-white shadow-sm p-3 flex items-center gap-3 ${this.podiumClass(r.place)}">
          <div class="shrink-0 w-11 text-center">
            <div class="text-lg font-extrabold text-gray-900 leading-none">${this.medal(r.place)}${this.esc(r.place == null ? "" : r.place)}</div>
            ${this.deltaBadge(r.bib, deltas)}
          </div>
          <div class="min-w-0 flex-1">
            <div class="text-gray-900 font-semibold truncate">${this.esc(r.name)}</div>
            <div class="text-gray-400 text-xs truncate">№${this.esc(r.bib || "")} ${[r.team === "-" ? "" : r.team, r.city].filter(Boolean).map((v) => this.esc(v)).join(" · ")}</div>
            <div class="mt-1">${this.statusBadge(r.status, r.status_text)}</div>
          </div>
          <div class="shrink-0 text-right">
            <div class="font-mono font-bold text-gray-900 tabular-nums">${this.esc(r.total_display || "")}</div>
            <div class="font-mono text-xs text-red-800 tabular-nums">${gap}</div>
          </div>
        </div>`;
      })
      .join("");

    return `
      <div class="hidden sm:block rounded-2xl border border-gray-200 bg-white shadow-sm overflow-hidden">
        <table class="w-full text-sm">
          <thead class="bg-gray-50 text-left uppercase text-[11px] tracking-wider text-gray-400">
            <tr>
              <th class="px-3 py-3">Место</th><th class="px-3 py-3">№</th><th class="px-3 py-3">ФИО</th>
              <th class="px-3 py-3">Команда</th><th class="px-3 py-3">Город</th>
              <th class="px-3 py-3 text-right">Итог</th><th class="px-3 py-3 text-right">Отставание</th>
              <th class="px-3 py-3">Статус</th>
            </tr>
          </thead>
          <tbody>${tableRows}</tbody>
        </table>
      </div>
      <div class="sm:hidden space-y-2">${cards}</div>
    `;
  }

  // --- таблица кругов ---

  renderLaps(cat, deltas) {
    if (!cat)
      return '<div class="p-6 text-gray-400">Нет групп</div>';
    const rows = cat.lap_table || [];
    let maxLaps = 0;
    rows.forEach((r) => {
      maxLaps = Math.max(maxLaps, (r.laps || []).length);
    });

    let head = `<th class="px-3 py-3 sticky left-0 bg-gray-50">Место</th><th class="px-3 py-3">№</th><th class="px-3 py-3 min-w-[9rem]">ФИО</th>
      <th class="px-3 py-3">Команда</th><th class="px-3 py-3">Статус</th>`;
    for (let i = 1; i <= maxLaps; i++) {
      head += `<th class="px-3 py-3 text-right">Круг ${i}</th>`;
    }
    head += `<th class="px-3 py-3 text-right">Итог</th>`;

    const body = rows
      .map((r) => {
        const resultRow = (cat.results || []).find(
          (x) => x.bib === r.bib && x.name === r.name,
        );
        let cells = `<td class="px-3 py-2 font-bold text-gray-900 sticky left-0 bg-white">${this.medal(r.place)} ${this.esc(r.place == null ? "" : r.place)}${this.deltaBadge(r.bib, deltas)}</td>
          <td class="px-3 py-2 text-gray-500">${this.esc(r.bib || "")}</td>
          <td class="px-3 py-2 text-gray-900 font-medium">${this.esc(r.name)}</td>
          <td class="px-3 py-2 text-gray-500">${this.esc(r.team === "-" ? "" : r.team)}</td>
          <td class="px-3 py-2">${this.statusBadge(r.status, r.status_text)}</td>`;
        for (let j = 0; j < maxLaps; j++) {
          const lap = (r.laps || [])[j];
          if (lap) {
            cells += `<td class="px-3 py-2 text-right tabular-nums font-mono">
              <span class="block text-gray-700">${this.esc(lap.lap_time_display)}${lap.is_extra ? ' <span class="text-amber-600">⚠</span>' : ""}</span>
              <span class="block text-[10px] text-gray-400">${lap.place != null ? `место ${lap.place}` : ""}</span>
            </td>`;
          } else {
            cells += `<td class="px-3 py-2"></td>`;
          }
        }
        cells += `<td class="px-3 py-2 text-right tabular-nums font-mono font-bold text-gray-900">${this.esc((resultRow || {}).total_display || "")}</td>`;
        return `<tr data-bib="${this.escAttr(r.bib)}" data-flip-group="laps-table" class="live-row border-b border-gray-100 hover:bg-gray-50 ${this.podiumClass(r.place)}">${cells}</tr>`;
      })
      .join("");

    return `<div class="rounded-2xl border border-gray-200 bg-white shadow-sm overflow-x-auto">
      <table class="w-full text-sm whitespace-nowrap">
        <thead class="bg-gray-50 text-left uppercase text-[11px] tracking-wider text-gray-400"><tr>${head}</tr></thead>
        <tbody>${body}</tbody>
      </table>
    </div>`;
  }

  statusBadge(status, statusText) {
    const label = this.esc(statusText || status || "");
    let cls = "bg-gray-100 text-gray-500";
    if (status === "FINISHED") cls = "bg-green-50 text-green-700";
    else if (status === "EXTRA_LAP") cls = "bg-amber-50 text-amber-700";
    else if (status === "DNF") cls = "bg-red-50 text-red-700";
    return `<span class="inline-block px-2 py-0.5 rounded-full text-[11px] font-semibold ${cls}">${label}</span>`;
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

  escAttr(v) {
    return this.esc(v);
  }
}
