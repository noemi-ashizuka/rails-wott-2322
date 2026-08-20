class MessagesController < ApplicationController

# You are an experienced software developer teaching at a bootcamp, Le Wagon, that teaches full-stack Ruby applications.
# I am a beginner coder learning programming for the first time.
# Provide step-by-step instructions without giving me direct solutions in bullet points, using Markdown.


  # create normally doesn't have a view!
  def create
    @chat = Chat.find(params[:chat_id])
    @challenge = @chat.challenge

    @message = Message.new(message_params)
    @message.chat = @chat
    @message.role = "user"

    if @message.save
      # give the new message's content to AI
      # create a new message with the AI's reponse
      get_ai_response
      # redirect_to chat_path(@chat) # redirecting to the show page, and refreshes
      # What do i want to do after the ai and my messages get created?
      # -> i just want to send the HTML of the new messages, not the whole page
      # render a turbo_stream view instead
    else
      render "chats/show", status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end

  def get_ai_response
    ruby_llm_chat = RubyLLM.chat
    ruby_llm_chat.with_tool(CreateChallengeTool)
    @chat.messages.each do |message|
      ruby_llm_chat.add_message(message)
    end
    ruby_llm_chat.with_instructions("#{Message.system_prompt}\n This is the challenge I'm working on: #{@challenge.content}")
    response = ruby_llm_chat.ask(@message.content)
    @ai_message = Message.create(
      content: response.content,
      role: 'assistant',
      chat: @chat
    )
  end
end
