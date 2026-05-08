// app\javascript\controllers\tags_controller.js

// https://stimulus.hotwired.dev/reference/controllers

import { Controller } from "@hotwired/stimulus"
import { FetchRequest } from '@rails/request.js'

export default class extends Controller {

  static targets = ["count", "preview", "selectedTagPreview", "toast", "presetDialog", "presetName", "presetMemo"]

  static values = {
    presetData: Object,
    generationSettings: Object
  }

  connect() {
    this.load()
    this.updateCounts()
    this.updateJsonPreview()
    this.updateSelectedTagPreview()
    console.log(this.presetDataValue)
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
    this.loadFromSessionData()
  }

  collect() {
    return {
      character_data: this.getSelectedTagsJson(),
      generation_settings: this.generationSettingsValue
    }
  }

  // https://developer.mozilla.org/ja/docs/Web/API/Window/sessionStorage
  getSelectedTagsJson() {
    return JSON.parse(sessionStorage.getItem("selectedTags") || "{}")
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
      const tags = characterData[category] || []

      if(tags.length == 0) return ""
      
      const categoryInfo = categoryMap[category];
      
      return [
        `<div class="preview-selected-category-title">`,
          `<span class="preview-category-dot" style="--category-color: ${categoryInfo.image_color};"></span>`,
          `<span>${categoryInfo.display_name}</span>`,
        `</div>`,
        `<div class="preview-selected-tag-list">`,
          tags.map(tag => `<div class="preview-selected-tag" style="--category-color: ${categoryInfo.image_color}">${tagMap[tag].display_name}</div>`).join(""),
        `</div>`
      ].join("");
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
          tag_ids: tagIds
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
          tag_ids: tagIds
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
}