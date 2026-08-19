import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="spinner"
export default class extends Controller {
  connect() {
    console.log("connected!");
  }

  start(event) {
    // insert icon
    // event.currentTarget // form
    event.currentTarget.insertAdjacentHTML(
      "beforeend",
      '<i class="fa-solid fa-spinner fa-spin-pulse"></i>',
    );
  }
}
