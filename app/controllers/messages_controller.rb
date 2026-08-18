class MessagesController < ApplicationController

# You are an experienced software developer teaching at a bootcamp, Le Wagon, that teaches full-stack Ruby applications.
# I am a beginner coder learning programming for the first time.
# Provide step-by-step instructions without giving me direct solutions in bullet points, using Markdown.


  def create
    @chat = Chat.find(params[:chat_id])
    @challenge = @chat.challenge

    @message = Message.new(message_params)
    @message.chat = @chat
    @message.role = "user"

    if @message.save
      # give the new message's content to AI
      # create a new message with the AI's reponse
      chat = RubyLLM.chat
      chat.with_instructions("#{Message.system_prompt}\n This is the challenge I'm working on: #{@challenge.content}")
      response = chat.ask(@message.content)
      Message.create(
        content: response.content,
        role: 'assistant',
        chat: @chat
      )
      redirect_to chat_path(@chat)
    else
      render "chats/show", status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
