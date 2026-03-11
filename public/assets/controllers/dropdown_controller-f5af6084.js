import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]

  connect() {
    this.isOpen = false
    this.hideOnEscape = this.hideOnEscape.bind(this)
    this.hideOnClickOutside = this.hideOnClickOutside.bind(this)
  }

  toggle() {
    this.isOpen ? this.hide() : this.show()
  }

  show() {
    this.isOpen = true
    this.menuTarget.classList.remove('hidden')
    
    // Add event listeners
    document.addEventListener('click', this.hideOnClickOutside)
    document.addEventListener('keydown', this.hideOnEscape)
    
    // Focus management
    this.menuTarget.setAttribute('aria-expanded', 'true')
  }

  hide() {
    if (!this.isOpen) return
    
    this.isOpen = false
    this.menuTarget.classList.add('hidden')
    
    // Remove event listeners
    document.removeEventListener('click', this.hideOnClickOutside)
    document.removeEventListener('keydown', this.hideOnEscape)
    
    // Focus management
    this.menuTarget.setAttribute('aria-expanded', 'false')
  }

  hideOnEscape(event) {
    if (event.key === 'Escape') {
      this.hide()
    }
  }

  hideOnClickOutside(event) {
    // Don't hide if clicking inside the dropdown menu or the button itself
    if (!this.element.contains(event.target) && !this.menuTarget.contains(event.target)) {
      this.hide()
    }
  }
}
