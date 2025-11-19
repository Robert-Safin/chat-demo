class Message < ApplicationRecord
  belongs_to :chat

  MAX_USER_MESSAGES = 5

  validate :user_message_limit, if: -> { self.role == "user" }

  private

  def user_message_limit
    if self.chat.messages.where(role: "user").count >= MAX_USER_MESSAGES
      self.errors.add(:content, "You can only send #{MAX_USER_MESSAGES} messages per chat.")
    end
  end
end
