import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]
  static values = { url: String }

  connect() {
    console.log("coupon-form controller connected")
  }

  apply() {
    if (!this.hasInputTarget) {
      console.warn("coupon-form: missing input target")
      return
    }

    const code = this.inputTarget.value.trim()
    if (!code) {
      alert("Por favor, digite um código de cupom")
      return
    }

    const destination = `${this.urlValue}?coupon_code=${encodeURIComponent(code)}`
    window.location.href = destination
  }

  handleKey(event) {
    if (event.key === "Enter") {
      event.preventDefault()
      this.apply()
    }
  }
}
