import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["content"]
  
  toggle() {
    const content = this.contentTarget
    
    if (content.classList.contains('hidden')) {
      this.show()
    } else {
      this.hide()
    }
  }
  
  show() {
    const content = this.contentTarget
    content.classList.remove('hidden')
    
    // Force reflow to enable transition
    void content.offsetHeight
    
    content.style.maxHeight = content.scrollHeight + 'px'
    content.style.opacity = '1'
  }
  
  hide() {
    const content = this.contentTarget
    content.style.maxHeight = '0'
    content.style.opacity = '0'
    
    // Wait for transition to complete before hiding
    setTimeout(() => {
      content.classList.add('hidden')
    }, 300)
  }
}
