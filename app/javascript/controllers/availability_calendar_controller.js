import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["block", "hiddenInput", "form", "submitButton", "selectedCount"]

  connect() {
    this.updateSelectedCount()
  }

  toggleBlock(event) {
    const button = event.currentTarget
    const blockTime = button.dataset.blockTime
    const hiddenInput = this.hiddenInputTargets.find(
      input => input.dataset.blockTime === blockTime
    )
    
    if (!hiddenInput) return

    const isSelected = button.dataset.selected === "true"
    
    if (isSelected) {
      // Desmarcar
      button.classList.remove("bg-blue-600", "hover:bg-blue-700", "text-white")
      button.classList.add("bg-gray-50", "hover:bg-blue-100", "text-gray-700")
      button.dataset.selected = "false"
      hiddenInput.disabled = true
      hiddenInput.removeAttribute("name")
    } else {
      // Marcar
      button.classList.remove("bg-gray-50", "hover:bg-blue-100", "text-gray-700")
      button.classList.add("bg-blue-600", "hover:bg-blue-700", "text-white")
      button.dataset.selected = "true"
      hiddenInput.disabled = false
      hiddenInput.setAttribute("name", "blocks[][start_time]")
    }

    this.updateSelectedCount()
  }

  updateSelectedCount() {
    const selectedBlocks = this.blockTargets.filter(
      block => block.dataset.selected === "true"
    ).length
    
    if (this.hasSelectedCountTarget) {
      this.selectedCountTarget.textContent = selectedBlocks
    }

    // Habilitar/desabilitar botão de submit
    if (this.hasSubmitButtonTarget) {
      this.submitButtonTarget.disabled = selectedBlocks === 0
      if (selectedBlocks === 0) {
        this.submitButtonTarget.classList.add("opacity-50", "cursor-not-allowed")
      } else {
        this.submitButtonTarget.classList.remove("opacity-50", "cursor-not-allowed")
      }
    }
  }
}

