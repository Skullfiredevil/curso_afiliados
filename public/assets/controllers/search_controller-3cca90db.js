import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["form", "input"]
  
  connect() {
    this.timeout = null
  }
  
  search() {
    // Clear existing timeout
    clearTimeout(this.timeout)
    
    // Set new timeout for debouncing (300ms)
    this.timeout = setTimeout(() => {
      this.submitForm()
    }, 300)
  }
  
  submitForm() {
    const form = document.getElementById('search-form')
    if (form) {
      // Use Turbo to submit the form without page reload
      form.requestSubmit()
    }
  }
}
