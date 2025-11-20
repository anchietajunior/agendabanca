import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["backdrop", "container"]

  connect() {
    document.body.style.overflow = "hidden"
    this.containerTarget.classList.add("opacity-0", "scale-95")
    setTimeout(() => {
      this.containerTarget.classList.remove("opacity-0", "scale-95")
      this.containerTarget.classList.add("opacity-100", "scale-100")
    }, 10)
  }

  disconnect() {
    document.body.style.overflow = ""
  }

  close() {
    this.containerTarget.classList.remove("opacity-100", "scale-100")
    this.containerTarget.classList.add("opacity-0", "scale-95")
    
    setTimeout(() => {
      this.element.remove()
    }, 200)
  }

  closeOnBackdrop(event) {
    if (event.target === this.backdropTarget) {
      this.close()
    }
  }

  closeOnEscape(event) {
    if (event.key === "Escape") {
      this.close()
    }
  }

  open(event) {
    if (event) {
      event.preventDefault()
    }
    const url = event?.currentTarget?.href || event?.target?.closest('a')?.href
    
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

