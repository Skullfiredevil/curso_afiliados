import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "menu", "openIcon", "closeIcon"]

  connect() {
    // Close menu when clicking outside
    this.closeOnOutsideClick = this.closeOnOutsideClick.bind(this)
    document.addEventListener('click', this.closeOnOutsideClick)
  }

  disconnect() {
    document.removeEventListener('click', this.closeOnOutsideClick)
  }

  toggle() {
    const isOpen = !this.menuTarget.classList.contains('hidden')
    
    if (isOpen) {
      this.close()
    } else {
      this.open()
    }
  }

  open() {
    this.menuTarget.classList.remove('hidden')
    this.openIconTarget.classList.add('hidden')
    this.closeIconTarget.classList.remove('hidden')
    
    // Prevent body scroll when menu is open
    document.body.style.overflow = 'hidden'
  }

  close() {
    this.menuTarget.classList.add('hidden')
    this.openIconTarget.classList.remove('hidden')
    this.closeIconTarget.classList.add('hidden')
    
    // Restore body scroll
    document.body.style.overflow = ''
  }

  closeOnOutsideClick(event) {
    // Check if click is outside the menu and button
    if (!this.element.contains(event.target) && !this.menuTarget.contains(event.target)) {
      this.close()
    }
  }
}
