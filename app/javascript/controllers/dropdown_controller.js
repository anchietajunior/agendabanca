import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "icon"]

  connect() {
    this.close()
  }

  toggle(event) {
    event.stopPropagation()
    if (this.menuTarget.classList.contains("hidden")) {
      this.open()
    } else {
      this.close()
    }
  }

  open() {
    this.menuTarget.classList.remove("hidden")
    this.iconTarget.classList.add("rotate-180")
    this.element.setAttribute("aria-expanded", "true")
    
    // Fechar ao clicar fora
    document.addEventListener("click", this.closeOnOutsideClick.bind(this))
  }

  close() {
    this.menuTarget.classList.add("hidden")
    this.iconTarget.classList.remove("rotate-180")
    this.element.setAttribute("aria-expanded", "false")
    
    // Remover listener
    document.removeEventListener("click", this.closeOnOutsideClick.bind(this))
  }

  closeOnOutsideClick(event) {
    if (!this.element.contains(event.target)) {
      this.close()
    }
  }

  disconnect() {
    document.removeEventListener("click", this.closeOnOutsideClick.bind(this))
  }
}

