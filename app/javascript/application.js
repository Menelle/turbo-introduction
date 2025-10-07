// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import { Turbo } from "@hotwired/turbo-rails";

// Custom Turbo Stream Actions
Turbo.StreamActions.drawer_open = createDrawerAction("open", 0);
Turbo.StreamActions.drawer_close = createDrawerAction("close", 1000);


function createDrawerAction(eventType, defaultTimeout) {
  return function () {
    const controller = this.getAttribute("controller");
    const target = this.getAttribute("target");
    const timeout = this.getAttribute("timeout") || defaultTimeout;
    let element;

    if (controller === null || controller === undefined) {
      element = document.querySelector('[data-controller*="drawer"]');
    } else {
      element = document.getElementById(controller);
    }
    if (element) {
      element.dispatchEvent(
        new CustomEvent(`drawer:${eventType}`, {
          detail: { target: target, timeout: parseInt(timeout, 10) },
        }),
      );
    }
  };
}
