# frozen_string_literal: true

module AiScreenAssistant
  module Rails
    class Message < ::ApplicationRecord
      self.table_name = "ai_screen_assistant_messages"

      attribute :metadata, :json, default: -> { {} }

      belongs_to :conversation, class_name: "AiScreenAssistant::Rails::Conversation", inverse_of: :messages
    end
  end
end
