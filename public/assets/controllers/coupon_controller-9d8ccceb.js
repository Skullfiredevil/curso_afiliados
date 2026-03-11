import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]
  static values = { url: String }

  connect() {
    console.log("Coupon controller connected!")
    console.log("URL value:", this.urlValue)
  }

  apply() {
    console.log("Apply button clicked!")
    const code = this.inputTarget.value.trim()
    console.log("Coupon code:", code)
    
    if (code) {
      console.log("Navigating to:", this.urlValue + "?coupon_code=" + encodeURIComponent(code))
      window.location.href = this.urlValue + "?coupon_code=" + encodeURIComponent(code)
    } else {
      alert("Por favor, digite um código de cupom")
    }
  }

  keypress(event) {
    console.log("Key pressed:", event.key)
    if (event.key === "Enter") {
      event.preventDefault()
      this.apply()
    }
  }
}
