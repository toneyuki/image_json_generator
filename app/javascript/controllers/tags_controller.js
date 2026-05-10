// app\javascript\controllers\tags_controller.js

// https://stimulus.hotwired.dev/reference/controllers

import { Controller } from "@hotwired/stimulus"
import { FetchRequest } from '@rails/request.js'

export default class extends Controller {

  static targets = ["count", "preview", "selectedTagPreview", "toast", "presetDialog", "presetName", "presetMemo", "importDialog", "importTextarea"]

  static values = {
    presetData: Object,
    generationSettings: Object,
    categories: Array
  }

  connect() {
    this.load()
    this.loadColors()
    this.updateCounts()
    this.updateJsonPreview()
    this.updateSelectedTagPreview()
  }

  toggle(event) {
    const tagName = event.target.value
    const categoryName = event.target.dataset.categoryName

    let selected_tags = this.getSelectedTagsJson()

    if(!selected_tags[categoryName]) {
      selected_tags[categoryName] = []
    }

    if (event.target.checked) {
      selected_tags[categoryName].push(tagName)
    } else {
      selected_tags[categoryName] =
        selected_tags[categoryName].filter(name => name !== tagName)
    }

    sessionStorage.setItem("selectedTags", JSON.stringify(selected_tags))

    this.updateCounts()
    this.updateJsonPreview()
    this.updateSelectedTagPreview()
  }

  load() {
    if(this.shouldLoadFromPreset()) {
      this.loadFromPreset()
      sessionStorage.setItem("loadedPresetId", String(this.presetDataValue.id))
    } else {
      this.loadFromSessionData()
    }
  }

  loadFromSessionData() {
    const selected_tags = this.getSelectedTagsJson()
    
    this.element.querySelectorAll("input[type=checkbox]").forEach(item => {
      const categoryName = item.dataset.categoryName
      item.checked = selected_tags[categoryName]?.includes(item.value)
    })
  }

  shouldLoadFromPreset() {
    if (!(this.hasPresetDataValue && this.presetDataValue.id)) {
      return false
    }
    return sessionStorage.getItem("loadedPresetId") !== String(this.presetDataValue.id) 
  }

  loadFromPreset() {
    let selected_tags = {}
    this.presetDataValue.tags.forEach(tag => {
      if(!selected_tags[tag.category_name]) {
        selected_tags[tag.category_name] = []
      }

      selected_tags[tag.category_name].push(tag.name)
    })

    sessionStorage.setItem("selectedTags", JSON.stringify(selected_tags))
    sessionStorage.setItem("selectedColors",
      JSON.stringify(this.presetDataValue.category_colors || {})
    )

    this.loadFromSessionData()
    this.loadColors()
  }

  loadColors() {
    const selectedColors = this.getSelectedColorsJson()

    this.element.querySelectorAll(".color-settings__button").forEach(button => {
      const categoryName = button.dataset.categoryName
      const colorSlot = button.dataset.colorSlot
      const color = selectedColors[categoryName]?.[colorSlot]

      const input = button
        .closest(".color-settings__item")
        .querySelector(".color-settings__input")

      if (color && input) {
        input.value = color
      }

      this.applyColorButtonStyle(button, color)
    })
  }

  openColorPicker(event) {
    const button = event.currentTarget

    const input = button.parentElement.querySelector(".color-settings__input")

    input.click()
  }

  collect() {
    return {
      character_data: this.buildCharacterData(),
      generation_settings: this.generationSettingsValue
    }
  }

  getSelectedTagsJson() {
    return JSON.parse(sessionStorage.getItem("selectedTags") || "{}")
  }

  getSelectedColorsJson() {
    return JSON.parse(sessionStorage.getItem("selectedColors") || "{}")
  }

  getSelectedTags(categoryName) {
    const selectedTags = this.getSelectedTagsJson()
    return selectedTags[categoryName] || []
  }

  getSelectedColors(categoryName) {
    const selectedColors = this.getSelectedColorsJson()
    return selectedColors[categoryName] || {}
  }


  buildCharacterData() {
    const result = {}

    this.categoriesValue.forEach(category => {
      const tags = this.getSelectedTags(category.name)
      const colors = category.has_colors ? this.getSelectedColors(category.name) : {}

      const hasTags = tags.length > 0
      const hasColors = Object.keys(colors).length > 0

      if(!hasTags && !hasColors) return

      const categoryData = {}

      if(hasTags) {
        categoryData.tags = tags
      }

      if(category.has_colors && hasColors) {
        categoryData.colors = colors
      }

      result[category.name] = categoryData
    })

    return result
  }

  // 左カラム カテゴリの選択中のタグ数
  updateCounts() {
    const selected = this.getSelectedTagsJson()

    this.countTargets.forEach((countElement) => {
      const categoryName = countElement.dataset.categoryName
      countElement.textContent = selected[categoryName]?.length || 0
    })
  }

  // 右カラム 選択中のタグを表示
  updateSelectedTagPreview() {
    const collect = this.collect()
    const characterData = collect.character_data
    
    const html_category = Object.keys(categoryMap).map((category) => {
      const categoryData = characterData[category]
      const tags = categoryData?.tags || []

      if(tags.length == 0) return ""
      
      const categoryInfo = categoryMap[category]

      const colors = categoryData?.colors || {}

      const colorIcons = Object.entries(colors).map(([slot, color]) => {
        return ` 
          <span
            class="preview-color-chip"
            title="${slot}"
            style="background-color: ${color};"
          ></span>
        `
      }).join("")
      
      return [
        `<div class="preview-selected-category-title">`,
          `<span class="preview-category-dot" style="--category-color: ${categoryInfo.image_color};"></span>`,
          `<span>${categoryInfo.display_name}</span>`,
          `<div class="preview-color-chip-list">${colorIcons}</div>`,
        `</div>`,
        `<div class="preview-selected-tag-list">`,
          tags.map(tag => `<div class="preview-selected-tag" style="--category-color: ${categoryInfo.image_color}">${tagMap[tag].display_name}</div>`).join(""),
        `</div>`
      ].join("")
    }).join("");

    this.selectedTagPreviewTarget.innerHTML = html_category;
  }

  // 右カラム JSONプレビューを表示
  updateJsonPreview() {
    const collect = this.collect()

    this.previewTarget.textContent =
      JSON.stringify(collect, null, 2)
  }

  async copyJsonPreview(event) {
    const button = event.currentTarget
    const jsonPreview = this.previewTarget.innerText

    try {
      await navigator.clipboard.writeText(jsonPreview)
      this.flashButton(button, "success")
    } catch {
      this.flashButton(button, "failed")
    }
  }

  updateColor(event) {
    const input = event.currentTarget

    const categoryName = input.dataset.categoryName
    const colorSlot = input.dataset.colorSlot
    const colorValue = input.value

    const selectedColors = this.getSelectedColorsJson()

    selectedColors[categoryName] ||= {}
    selectedColors[categoryName][colorSlot] = colorValue

    sessionStorage.setItem("selectedColors", JSON.stringify(selectedColors))

    const button = input
      .closest(".color-settings__item")
      .querySelector(".color-settings__button")

    this.applyColorButtonStyle(button, colorValue)

    this.updateJsonPreview()
    this.updateSelectedTagPreview()
  }

  clearColors(event) {
    const categoryName =
      event.currentTarget.dataset.categoryName

    const selectedColors =
      this.getSelectedColorsJson()

    delete selectedColors[categoryName]

    sessionStorage.setItem(
      "selectedColors",
      JSON.stringify(selectedColors)
    )

    this.loadColors()

    this.updateJsonPreview()
    this.updateSelectedTagPreview()
  }

  flashButton(button, status) {
    button.classList.add(`is-${status}`)

    setTimeout(() => {
      button.classList.remove(`is-${status}`)
    }, 2000)
  }

  openPresetDialog() {
    this.presetDialogTarget.classList.remove("is-hidden")
  }

  closePresetDialog() {
    this.presetDialogTarget.classList.add("is-hidden")
  }

  handleSavePreset(event) {
    if(this.hasPresetDataValue && this.presetDataValue.id) {
      this.updatePreset(event)
    } else {
      this.openPresetDialog()
    }
  }

  openImportDialog() {
    this.importTextareaTarget.value = ""
    this.importDialogTarget.classList.remove("is-hidden")
  }

  closeImportDialog() {
    this.importDialogTarget.classList.add("is-hidden")
  }

  async savePreset(event) {
    const button = event.currentTarget;

    const selectedTags = this.getSelectedTagsJson()
    const tagIds = Object.values(selectedTags)
      .flat()
      .map(tagName => tagMap[tagName].id)

    const request = new FetchRequest('post', '/presets', {
      body: JSON.stringify({
        preset: {
          name: this.presetNameTarget.value,
          description: this.presetMemoTarget.value,
          tag_ids: tagIds,
          category_colors: this.getSelectedColorsJson()
        }
      })
    })

    const response = await request.perform()

    if (response.ok) {
      this.flashButton(button, "success")
      this.closePresetDialog()
    } else {
      this.flashButton(button, "failed")
    }
  }

  async updatePreset(event) {
    const button = event.currentTarget
    const selectedTags = this.getSelectedTagsJson()
    const tagIds = Object.values(selectedTags)
    .flat()
    .map(tagName => tagMap[tagName].id)

    const request = new FetchRequest('patch', `/presets/${this.presetDataValue.id}`, {
      body: JSON.stringify({
        preset: {
          name: this.presetDataValue.name,
          description: this.presetDataValue.description,
          tag_ids: tagIds,
          category_colors: this.getSelectedColorsJson()
        }
      })
    })

    const response = await request.perform()

    if (response.ok) {
      this.flashButton(button, "success")
    } else {
      this.flashButton(button, "failed")
    }
  }

  applyColorButtonStyle(button, color) {
    if (color) {
      button.textContent = color
      button.style.setProperty("--selected-color", color)
      button.classList.add("is-selected")
    } else {
      button.textContent = "選択"
      button.style.removeProperty("--selected-color")
      button.classList.remove("is-selected")
    }
  }

  importPreset() {
    try {
      const text = this.importTextareaTarget.value
      const json = JSON.parse(text)
      const characterData = json.character_data
      const selectedTags = {}
      const selectedColors = {}

      Object.entries(characterData).forEach(([categoryName, categoryData]) => {
        const tags = categoryData.tags || []
        selectedTags[categoryName] = tags

        if(categoryData.colors) {
          selectedColors[categoryName] = categoryData.colors
        }
      })

      this.selectedTags = selectedTags
      sessionStorage.setItem(
        "selectedTags",
        JSON.stringify(this.selectedTags)
      )

      this.selectedColors = selectedColors
      sessionStorage.setItem(
        "selectedColors",
        JSON.stringify(this.selectedColors)
      )

      this.loadFromSessionData()
      this.loadColors()
      this.updateCounts()
      this.updateJsonPreview()
      this.updateSelectedTagPreview()

      this.closeImportDialog()

    } catch(error) {
      console.error(error)
      alert("JSONの読み込みに失敗しました")
    }
  }

  clearAll(event) {
    const ok = window.confirm("選択中のタグをすべてクリアします。よろしいですか？")

    if (!ok) {
      event.preventDefault()
      return
    }

    sessionStorage.removeItem("selectedTags")
    sessionStorage.removeItem("selectedColors")

    this.selectedTags = {}

    this.element.querySelectorAll("input[type=checkbox]").forEach(input => {
      input.checked = false
    })
    this.updateCounts()
    this.updateSelectedTagPreview()
    this.updateJsonPreview()
  }
}