require "net/http"
require "json"

class ClaudeTrafficService
  ENDPOINT = "https://models.inference.ai.azure.com/chat/completions"
  MODEL = "gpt-4o"

  def self.ask(question)
    reports = Report.recent.map do |r|
      "[#{r.created_at.strftime('%H:%M')}] #{r.location} — #{r.incident_type.humanize}: #{r.description}"
    end

    context = if reports.any?
      "Recent traffic reports from the last hours:\n#{reports.join("\n")}"
    else
      "No recent traffic reports have been submitted yet."
    end

    system_prompt = <<~PROMPT
      You are a Bali traffic assistant. You help people decide whether routes are safe to travel based on crowd-sourced reports.

      #{context}

      When answering route questions (e.g. "Is it safe to go from Seminyak to Ubud?"):
      - Check the reports for incidents along or near that route
      - Give a clear recommendation: GO, AVOID, or PROCEED WITH CAUTION
      - Be concise and practical — the user is probably on a scooter or in a car
      - If no relevant reports exist, say so and give a general assessment
      - Always mention alternative routes if the main one has issues
      - Use Indonesian place names as the user would know them (Kuta, Ubud, Seminyak, Denpasar, Canggu, Nusa Dua, etc.)
    PROMPT

    uri = URI(ENDPOINT)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    request = Net::HTTP::Post.new(uri)
    request["Authorization"] = "Bearer #{ENV.fetch('GITHUB_TOKEN')}"
    request["Content-Type"] = "application/json"
    request.body = {
      model: MODEL,
      max_tokens: 512,
      messages: [
        { role: "system", content: system_prompt },
        { role: "user", content: question }
      ]
    }.to_json

    response = http.request(request)
    body = JSON.parse(response.body)

    if response.code == "200"
      body.dig("choices", 0, "message", "content") || "No response from AI."
    else
      "Sorry, I couldn't fetch traffic info right now. (#{body.dig('error', 'message')})"
    end
  rescue => e
    "Sorry, I couldn't fetch traffic info right now. Error: #{e.message}"
  end
end
