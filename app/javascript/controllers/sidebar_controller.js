import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["sidebar", "overlay"]

  connect() {
    // Close sidebar on escape key
    this.handleEscape = this.handleEscape.bind(this)
    document.addEventListener('keydown', this.handleEscape)
  }

  disconnect() {
    document.removeEventListener('keydown', this.handleEscape)
  }

  show() {
    this.sidebarTarget.classList.remove('-translate-x-full')
    this.overlayTarget.classList.remove('hidden')
    
    // Prevent body scroll when sidebar is open on mobile
    if (window.innerWidth < 1024) {
      document.body.style.overflow = 'hidden'
    }
  }

  hide() {
    this.sidebarTarget.classList.add('-translate-x-full')
    this.overlayTarget.classList.add('hidden')
    
    // Restore body scroll
    document.body.style.overflow = ''
  }

  handleEscape(event) {
    if (event.key === 'Escape') {
      this.hide()
    }
  }
}
