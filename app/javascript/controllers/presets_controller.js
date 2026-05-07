import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="presets"
export default class extends Controller {

  static targets = ["input", "menu"]
  connect() {

  }

  clear() {
    this.inputTarget.value = ""
  }

  toggleMenu(event) {
    event.preventDefault()
    event.stopPropagation()

    this.menuTarget.classList.toggle("is-hidden")
  }
}