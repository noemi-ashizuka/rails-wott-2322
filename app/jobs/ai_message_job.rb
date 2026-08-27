class AiMessageJob < ApplicationJob
  include ActionView::RecordIdentifier

  queue_as :default

  # .perform_now -> syncronously (runs and we wait for the job to finish one at the time)
  # .perform_later -> async (runs and you can do multiple)

  def perform(user_message, assistant_message)
    chat = user_message.chat
    challenge = chat.challenge
    ruby_llm_chat = RubyLLM.chat
    ruby_llm_chat.with_tool(CreateChallengeTool)
    chat.messages.where.not(id: assistant_message.id).each do |message|
      ruby_llm_chat.add_message(message)
    end
    ruby_llm_chat.with_instructions("#{Message.system_prompt}\n This is the challenge I'm working on: #{challenge.content}")
    response = ruby_llm_chat.ask(user_message.content)
    # update the message from ellipsis to actual answer
    assistant_message.update(content: response.content)
    # we need to append this message and replace the ...
    # which part of the dom do I want to update?
    # with what do we want to update?
    Turbo::StreamsChannel.broadcast_replace_to(
      chat,
      target: dom_id(assistant_message),
      partial: 'messages/message', locals: { message: assistant_message }
    )
  end
end
