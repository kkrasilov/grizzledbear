import { Turbo } from "@hotwired/turbo-rails";
import "./controllers";
import "preline";
import "./application.scss";

// Import images to make them available
import "../images/preview.png";
import "../images/preview.jpg";
import "../images/preview_dh.png";
import "../images/preview_dh.jpg";

// Initialize Preline on Turbo navigation
document.addEventListener("turbo:load", () => {
  if (window.HSStaticMethods) {
    window.HSStaticMethods.autoInit();
  }
});

document.addEventListener("turbo:render", () => {
  if (window.HSStaticMethods) {
    window.HSStaticMethods.autoInit();
  }
});

// Countdown Timer
function updateCountdown() {
  const targetDate = new Date("2026-05-30T00:00:00");
  const now = new Date();
  const diff = targetDate - now;

  if (diff > 0) {
    const days = Math.floor(diff / (1000 * 60 * 60 * 24));
    const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
    const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
    const seconds = Math.floor((diff % (1000 * 60)) / 1000);

    const countdownElement = document.getElementById("countdown");
    if (countdownElement) {
      countdownElement.textContent = `${days}д ${hours}ч ${minutes}м ${seconds}с`;
    }
  } else {
    const countdownElement = document.getElementById("countdown");
    if (countdownElement) {
      countdownElement.textContent = "Гонка началась!";
    }
  }
}

// Update countdown every second
setInterval(updateCountdown, 1000);
updateCountdown();

console.log("Vite ⚡️ Rails");
