import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="toggle"
export default class extends Controller {
  static targets = ["hide", "show"]

  connect() {
    console.log('connected');
  }

  call(e) {
    e.preventDefault();
    this.hideTarget.classList.toggle("d-none")
    this.showTarget.classList.toggle("d-none")
  }

}
