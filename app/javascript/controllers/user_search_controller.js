import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "results", "selected"]
  static values = { url: String }

  connect() {
    this.searchTimeout = null
  }

  search() {
    clearTimeout(this.searchTimeout)
    
    const query = this.inputTarget.value.trim()
    
    if (query.length < 2) {
      this.resultsTarget.innerHTML = ""
      this.resultsTarget.classList.add("hidden")
      return
    }

    this.searchTimeout = setTimeout(() => {
      this.performSearch(query)
    }, 300)
  }

  async performSearch(query) {
    const url = `${this.urlValue}?search=${encodeURIComponent(query)}`
    
    try {
      const response = await fetch(url, {
        headers: {
          Accept: "application/json"
        }
      })
      
      const users = await response.json()
      this.displayResults(users)
    } catch (error) {
      console.error("Error searching users:", error)
    }
  }

  displayResults(users) {
    if (users.length === 0) {
      this.resultsTarget.innerHTML = `
        <div class="p-4 text-center text-gray-500 text-sm">
          Nenhum professor encontrado
        </div>
      `
      this.resultsTarget.classList.remove("hidden")
      return
    }

    const html = users.map(user => `
      <button
        type="button"
        class="w-full text-left px-4 py-3 hover:bg-blue-50 transition-colors border-b border-gray-100 last:border-b-0"
        data-action="click->user-search#selectUser"
        data-user-id="${user.id}"
        data-user-name="${user.name}"
        data-user-email="${user.email || ''}"
      >
        <div class="flex items-center">
          <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center mr-3">
            <span class="text-blue-600 font-semibold text-xs">
              ${user.name.charAt(0).toUpperCase()}
            </span>
          </div>
          <div>
            <div class="font-medium text-gray-900">${user.name}</div>
            ${user.email ? `<div class="text-xs text-gray-500">${user.email}</div>` : ''}
          </div>
        </div>
      </button>
    `).join("")

    this.resultsTarget.innerHTML = html
    this.resultsTarget.classList.remove("hidden")
  }

  selectUser(event) {
    const button = event.currentTarget
    const userId = button.dataset.userId
    const userName = button.dataset.userName
    
    // Atualizar o input com o nome do usuário selecionado
    this.inputTarget.value = userName
    this.selectedTarget.value = userId
    
    // Esconder resultados
    this.resultsTarget.classList.add("hidden")
  }

  clear() {
    this.inputTarget.value = ""
    this.selectedTarget.value = ""
    this.resultsTarget.classList.add("hidden")
  }
}

