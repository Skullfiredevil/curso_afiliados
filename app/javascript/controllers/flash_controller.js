import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["flash"]
  
  connect() {
    // Auto-hide flash messages after 5 seconds
    setTimeout(() => {
      this.hide()
    }, 5000)
  }
  
  hide() {
    if (this.hasFlashTarget) {
      this.flashTarget.classList.add('opacity-0', 'transition-opacity', 'duration-500')
      setTimeout(() => {
        this.flashTarget.remove()
      }, 500)
    }
  }
  
  close() {
    this.hide()
  }
}
