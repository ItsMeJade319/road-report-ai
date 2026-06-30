import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["messages", "input", "submit"]

  suggest(event) {
    this.inputTarget.value = event.currentTarget.dataset.question
    this.inputTarget.form.requestSubmit()
  }

  onSubmitStart(event) {
    const question = event.detail.formSubmission.body.get("question")?.trim()
    if (!question) return

    this.appendUserMessage(question)
    this.appendLoading()
    this.inputTarget.value = ""
    this.submitTarget.disabled = true
    this.scrollToBottom()
  }

  appendUserMessage(text) {
    const div = document.createElement("div")
    div.className = "flex justify-end"
    div.innerHTML = `
      <div class="bg-orange-500 text-white rounded-2xl rounded-tr-sm px-4 py-3 max-w-xs shadow-sm">
        ${this.escapeHtml(text)}
      </div>`
    this.messagesTarget.appendChild(div)
  }

  appendLoading() {
    const div = document.createElement("div")
    div.className = "flex justify-start"
    div.innerHTML = `
      <div class="bg-white border border-gray-200 text-gray-800 rounded-2xl rounded-tl-sm px-4 py-3 shadow-sm">
        <div class="text-xs text-orange-500 font-semibold mb-1">🛵 Traffic AI</div>
        <div class="flex gap-1 items-center h-4">
          <div class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay:0ms"></div>
          <div class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay:150ms"></div>
          <div class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay:300ms"></div>
        </div>
      </div>`
    this.messagesTarget.appendChild(div)
  }

  scrollToBottom() {
    this.messagesTarget.scrollTop = this.messagesTarget.scrollHeight
  }

  escapeHtml(text) {
    const div = document.createElement("div")
    div.appendChild(document.createTextNode(text))
    return div.innerHTML
  }
}
