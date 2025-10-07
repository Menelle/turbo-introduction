import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["toggleDrawer", "toggleBackdrop"];

  static values = {
    open: { type: Boolean, default: false },
  };

  connect() {
    this.setupEventListeners();
    this.closeAll();
  }

  open(event) {
    event.preventDefault();
    const config = this.extractConfigFromEvent(event);
    this.performOpen(config);
  }

  close(event) {
    event.preventDefault();
    const config = this.extractConfigFromEvent(event);
    this.performClose(config);
  }

  closeAll() {
    this.performClose({ targetId: null, direction: "right", timeout: 0 });
  }

  clickOutside(event) {
    const visibleModal = document.querySelector(
      '[data-modal-target*="toggleModal"]:not(.hidden)',
    );
    if (visibleModal) {
      return;
    }

    const config = this.extractConfigFromEvent(event);
    const targetDrawer = this.findDrawerById(config.targetId);

    if (targetDrawer?.openValue && !targetDrawer.contains(event.target)) {
      this.performClose(config);
    }
  }

  focusFirstFormField(drawer) {
    // Small delay to ensure drawer is fully visible
    setTimeout(() => {
      const formFields = drawer.querySelectorAll(
        'input:not([type="hidden"]):not([disabled]), ' +
          "textarea:not([disabled]), " +
          "select:not([disabled]), " +
          "button:not([disabled])",
      );

      if (formFields.length === 0) return;

      const firstField = formFields[0];
      firstField.focus();

      const selectableTypes = [
        "text",
        "email",
        "tel",
        "password",
        "url",
        "search",
      ];
      if (selectableTypes.includes(firstField.type)) {
        firstField.select();
      }
    }, 50);
  }

  // private

  setupEventListeners() {
    // NOTE: Custom events from Turbo Stream helpers
    // used by turbo_stream.drawer_open and turbo_stream.drawer_close
    // app/javascript/application.js
    // app/helpers/turbo_streams/drawer_helper.rb
    this.element.addEventListener("drawer:open", (event) => {
      const config = this.extractConfigFromCustomEvent(event);
      this.performOpen(config);
    });

    this.element.addEventListener("drawer:close", (event) => {
      const config = this.extractConfigFromCustomEvent(event);
      this.performClose(config);
    });
  }

  extractConfigFromCustomEvent(event) {
    return {
      targetId: event.detail?.target || "drawer-toggle",
      direction: "right",
      timeout: event.detail?.timeout || 0,
    };
  }

  extractConfigFromEvent(event) {
    return {
      targetId: event.params?.id || "drawer-toggle",
      direction: event.params?.direction || "right",
      timeout: 0,
    };
  }

  performOpen({ targetId, direction, timeout }) {
    setTimeout(() => {
      const targetDrawer = this.findDrawerById(targetId);

      if (!targetDrawer) return;

      this.showBackdrop();
      this.showDrawer(targetDrawer, direction);
      this.focusFirstFormField(targetDrawer);
    }, timeout);
  }

  findDrawerById(id) {
    return this.toggleDrawerTargets.find((drawer) => drawer.id === id);
  }

  performClose({ targetId, direction, timeout }) {
    setTimeout(() => {
      const targetDrawers =
        targetId === null
          ? this.toggleDrawerTargets
          : [this.findDrawerById(targetId)].filter(Boolean);

      if (targetDrawers.length === 0) return;

      this.hideBackdrop();
      targetDrawers.forEach((drawer) => {
        this.hideDrawer(drawer, direction);
      });
    }, timeout);
  }

  showBackdrop() {
    if (this.hasToggleBackdropTarget) {
      this.toggleBackdropTarget.classList.remove("hidden");
    }
  }

  hideBackdrop() {
    if (this.hasToggleBackdropTarget) {
      this.toggleBackdropTarget.classList.add("hidden");
    }
  }

  showDrawer(drawer, direction) {
    drawer.classList.add(`!${direction}-0`);
    drawer.openValue = true;
  }

  hideDrawer(drawer, direction) {
    drawer.classList.remove(`!${direction}-0`);
    drawer.openValue = false;
  }
}
