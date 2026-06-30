class ChatController < ApplicationController
  def show
    @messages = session[:chat_messages] || []
  end

  def clear
    session.delete(:chat_messages)
    redirect_to chat_path
  end

  def ask
    question = params[:question].to_s.strip
    return redirect_to chat_path if question.blank?

    @messages = session[:chat_messages] || []
    @messages << { "role" => "user", "content" => question }

    answer = ClaudeTrafficService.ask(question)
    @messages << { "role" => "assistant", "content" => answer }

    session[:chat_messages] = @messages.last(20)
    redirect_to chat_path
  end
end
