import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { url: String }

  open(event) {
    // Garantir que é apenas um evento de click do mouse (botão esquerdo)
    if (event.type !== "click") {
      return
    }
    
    event.preventDefault()
    event.stopPropagation()
    event.stopImmediatePropagation()
    
    const url = this.urlValue || this.element.dataset.modalLinkUrlValue
    
    if (!url) return
    
    fetch(url, {
      headers: {
        Accept: "text/vnd.turbo-stream.html"
      }
    })
    .then(response => response.text())
    .then(html => {
      Turbo.renderStreamMessage(html)
    })
    .catch(error => {
      console.error("Error loading modal:", error)
    })
  }
}

