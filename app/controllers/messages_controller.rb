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
      @assistant_message = Message.create(
        content: '<i class="fa-solid fa-ellipsis fa-beat-fade"></i>',
        role: 'assistant',
        chat: @chat
      )
      # call the job
      AiMessageJob.perform_later(@message, @assistant_message)

      respond_to do |format|
        format.html { redirect_to chat_path(@chat) }
        format.turbo_stream # renders create.turbo_stream.erb
      end

    else
      render "chats/show", status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end

  # def get_ai_response
  #   ruby_llm_chat = RubyLLM.chat
  #   ruby_llm_chat.with_tool(CreateChallengeTool)
  #   @chat.messages.each do |message|
  #     ruby_llm_chat.add_message(message)
  #   end
  #   ruby_llm_chat.with_instructions("#{Message.system_prompt}\n This is the challenge I'm working on: #{@challenge.content}")
  #   response = ruby_llm_chat.ask(@message.content)
  #   @ai_message = Message.create(
  #     content: response.content,
  #     role: 'assistant',
  #     chat: @chat
  #   )
  # end
end
