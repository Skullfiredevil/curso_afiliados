import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "input", "feedback"]
  
  copy(event) {
    event.preventDefault()
    
    const text = this.inputTarget.value
    const originalText = this.buttonTarget.textContent
    
    // Copy to clipboard
    navigator.clipboard.writeText(text).then(() => {
      // Show success feedback
      this.showFeedback('Copiado!', 'success')
      
      // Reset button text after 2 seconds
      setTimeout(() => {
        this.buttonTarget.textContent = originalText
        this.hideFeedback()
      }, 2000)
    }).catch(err => {
      console.error('Failed to copy text: ', err)
      this.showFeedback('Erro!', 'error')
      
      // Reset button text after 2 seconds
      setTimeout(() => {
        this.buttonTarget.textContent = originalText
        this.hideFeedback()
      }, 2000)
    })
  }
  
  showFeedback(message, type) {
    // Update button text
    this.buttonTarget.textContent = message
    
    // Update button classes based on type
    this.buttonTarget.classList.remove('bg-blue-600', 'hover:bg-blue-700', 'bg-green-600', 'hover:bg-green-700', 'bg-red-600', 'hover:bg-red-700')
    
    if (type === 'success') {
      this.buttonTarget.classList.add('bg-green-600', 'hover:bg-green-700')
    } else if (type === 'error') {
      this.buttonTarget.classList.add('bg-red-600', 'hover:bg-red-700')
    }
    
    // Show feedback target if it exists
    if (this.hasFeedbackTarget) {
      this.feedbackTarget.textContent = message
      this.feedbackTarget.classList.remove('hidden')
      this.feedbackTarget.classList.remove('text-green-600', 'text-red-600')
      
      if (type === 'success') {
        this.feedbackTarget.classList.add('text-green-600')
      } else if (type === 'error') {
        this.feedbackTarget.classList.add('text-red-600')
      }
    }
  }
  
  hideFeedback() {
    // Reset button to original state
    this.buttonTarget.classList.remove('bg-green-600', 'hover:bg-green-700', 'bg-red-600', 'hover:bg-red-700')
    this.buttonTarget.classList.add('bg-blue-600', 'hover:bg-blue-700')
    this.buttonTarget.textContent = 'Copiar'
    
    // Hide feedback target if it exists
    if (this.hasFeedbackTarget) {
      this.feedbackTarget.classList.add('hidden')
    }
  }
}
