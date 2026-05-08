import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "sliderWidth",
    "sliderHeight",
    "preview",
    "inputWidth",
    "inputHeight"
  ]

  static values = {
    options: Array
  }

  connect() {
    this.updatePreview()
  }

  updatePreview() {
    const widthIndex = Number(this.sliderWidthTarget.value)
    const heightIndex = Number(this.sliderHeightTarget.value)

    const width = this.optionsValue[widthIndex]
    const height = this.optionsValue[heightIndex]

    this.previewTarget.textContent = `${width}x${height}`

    this.inputWidthTarget.value = width
    this.inputHeightTarget.value = height
  }

  setWidth(event) {
    this.sliderWidthTarget.value = event.currentTarget.dataset.index
    this.updatePreview()
  }

  setHeight(event) {
    this.sliderHeightTarget.value = event.currentTarget.dataset.index
    this.updatePreview()
  }
}