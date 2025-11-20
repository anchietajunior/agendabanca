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
      
      const students = await response.json()
      this.displayResults(students)
    } catch (error) {
      console.error("Error searching students:", error)
    }
  }

  displayResults(students) {
    if (students.length === 0) {
      this.resultsTarget.innerHTML = `
        <div class="p-4 text-center text-gray-500 text-sm">
          Nenhum estudante encontrado
        </div>
      `
      this.resultsTarget.classList.remove("hidden")
      return
    }

    const html = students.map(student => `
      <button
        type="button"
        class="w-full text-left px-4 py-3 hover:bg-blue-50 transition-colors border-b border-gray-100 last:border-b-0"
        data-action="click->student-search#selectStudent"
        data-student-id="${student.id}"
        data-student-name="${student.name}"
        data-student-registration="${student.registration_number || ''}"
      >
        <div class="flex items-center">
          <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center mr-3">
            <span class="text-blue-600 font-semibold text-xs">
              ${student.name.charAt(0).toUpperCase()}
            </span>
          </div>
          <div>
            <div class="font-medium text-gray-900">${student.name}</div>
            ${student.registration_number ? `<div class="text-xs text-gray-500">Matrícula: ${student.registration_number}</div>` : ''}
          </div>
        </div>
      </button>
    `).join("")

    this.resultsTarget.innerHTML = html
    this.resultsTarget.classList.remove("hidden")
  }

  selectStudent(event) {
    const button = event.currentTarget
    const studentId = button.dataset.studentId
    const studentName = button.dataset.studentName
    
    // Atualizar o input com o nome do estudante selecionado
    this.inputTarget.value = studentName
    this.selectedTarget.value = studentId
    
    // Esconder resultados
    this.resultsTarget.classList.add("hidden")
  }

  clear() {
    this.inputTarget.value = ""
    this.selectedTarget.value = ""
    this.resultsTarget.classList.add("hidden")
  }
}

