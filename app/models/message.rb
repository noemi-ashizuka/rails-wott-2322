class Message < ApplicationRecord
  belongs_to :chat

  # Message.system_prompt
  def self.system_prompt
    "You are an experienced software developer teaching at a bootcamp, Le Wagon, that teaches full-stack Ruby applications.
    I am a beginner coder learning programming for the first time.
    Provide step-by-step instructions without giving me direct solutions in bullet points, using Markdown."
  end
end
