# frozen_string_literal: true

require "securerandom"

module AiScreenAssistant
  module Rails
    class ActiveRecordStore < ::AiScreenAssistant::ConversationStore
      def create_thread(metadata: {})
        conv = Conversation.create!(
          external_thread_id: SecureRandom.uuid,
          metadata: stringify(metadata.merge("created_at" => Time.now.utc.iso8601(6)))
        )
        conv.external_thread_id
      end

      def append_message(thread_id, role, content, metadata: {})
        conv = Conversation.find_by!(external_thread_id: thread_id)
        msg = conv.messages.create!(
          role: role.to_s,
          content: content.to_s,
          metadata: stringify(metadata)
        )
        AiScreenAssistant::ChatMessage.new(
          role: msg.role,
          content: msg.content,
          metadata: msg.metadata || {},
          created_at: msg.created_at
        )
      end

      def messages(thread_id)
        conv = Conversation.find_by!(external_thread_id: thread_id)
        conv.messages.order(:id).map do |msg|
          AiScreenAssistant::ChatMessage.new(
            role: msg.role,
            content: msg.content,
            metadata: msg.metadata || {},
            created_at: msg.created_at
          )
        end
      end

      def thread_metadata(thread_id)
        conv = Conversation.find_by!(external_thread_id: thread_id)
        conv.metadata || {}
      end

      def update_thread_metadata(thread_id, metadata)
        conv = Conversation.find_by!(external_thread_id: thread_id)
        conv.update!(metadata: thread_metadata(thread_id).merge(stringify(metadata)))
      end

      def export_thread_jsonl(thread_id)
        AiScreenAssistant::Exporter.messages_to_jsonl(messages(thread_id))
      end

      private

      def stringify(obj)
        case obj
        when Hash then obj.transform_keys(&:to_s).transform_values { |v| stringify(v) }
        when Array then obj.map { |v| stringify(v) }
        else obj
        end
      end
    end
  end
end
