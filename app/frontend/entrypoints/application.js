import "./application.scss";
import "preline";
import "@hotwired/turbo-rails";
import "./controllers";

// Import images to make them available
import.meta.glob("/images/previews/**/current.png", { eager: true });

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

console.log("Vite ⚡️ Rails");
