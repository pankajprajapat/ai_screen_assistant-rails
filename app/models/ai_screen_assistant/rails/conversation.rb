# frozen_string_literal: true

module AiScreenAssistant
  module Rails
    class Conversation < ::ApplicationRecord
      self.table_name = "ai_screen_assistant_conversations"

      attribute :metadata, :json, default: -> { {} }

      has_many :messages, class_name: "AiScreenAssistant::Rails::Message", dependent: :destroy, inverse_of: :conversation

      validates :external_thread_id, presence: true, uniqueness: true
    end
  end
end
