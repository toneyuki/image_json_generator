import { Controller } from "@hotwired/stimulus"
import { FetchRequest } from '@rails/request.js'

// Connects to data-controller="presets"
export default class extends Controller {

  static targets = ["input", "menu"]
  connect() {

  }

  openPreset(event) {
    event.preventDefault()
    event.stopPropagation()

    sessionStorage.removeItem("loadedPresetId")

    window.location.href = event.currentTarget.href
  }

  clear() {
    this.inputTarget.value = ""
  }

  toggleMenu(event) {
    event.preventDefault()
    event.stopPropagation()

    this.menuTarget.classList.toggle("is-hidden")
  }

  editPreset() {
    console.log("編集")
  }

  async duplicatePreset(event) {
    event.preventDefault()
    event.stopPropagation()

    const presetId = event.currentTarget.dataset.presetId

    const request = new FetchRequest("post", `/presets/${presetId}/duplicate`)
    const response = await request.perform()

    if (response.ok) {
      window.location.reload()
    }
  }

  async deletePreset(event) {
    event.preventDefault()
    event.stopPropagation()

    if (!confirm("このプリセットを削除しますか？")) return

    const presetId = event.currentTarget.dataset.presetId
    console.log("delete presetId:", presetId)

    const request = new FetchRequest("delete", `/presets/${presetId}`)
    const response = await request.perform()

    if (response.ok) {
      window.location.reload()
    }
  }
}