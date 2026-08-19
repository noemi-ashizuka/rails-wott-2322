import { Controller } from "@hotwired/stimulus";
import Typed from "typed.js";

// Connects to data-controller="typed"
export default class extends Controller {
  connect() {
    var typed = new Typed("#banner-text", {
      strings: ["Ask questions.", "Get answers."],
      typeSpeed: 30,
    });
  }
}
