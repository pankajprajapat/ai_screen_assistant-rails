# frozen_string_literal: true

module AiScreenAssistant
  module Rails
    # Include in a controller and set `ai_screen_assistant_orchestrator` on the class.
    #
    #   class Api::AssistantController < ApplicationController
    #     include AiScreenAssistant::Rails::ChatEndpoint
    #     self.ai_screen_assistant_orchestrator = MY_ORCHESTRATOR
    #
    #     def create
    #       ai_screen_assistant_respond
    #     end
    #   end
    module ChatEndpoint
      extend ActiveSupport::Concern

      class_methods do
        attr_accessor :ai_screen_assistant_orchestrator
      end

      def ai_screen_assistant_respond
        orch = self.class.ai_screen_assistant_orchestrator
        if orch.nil?
          raise AiScreenAssistant::ConfigurationError,
                "Set #{self.class.name}.ai_screen_assistant_orchestrator = AiScreenAssistant::ChatOrchestrator.new(...)"
        end

        body = ai_screen_assistant_body
        screen = build_screen_context(body[:screen_context] || {})
        result = orch.respond(
          thread_id: body[:thread_id],
          user_message: body[:message].to_s,
          screen_context: screen,
          credential_context: ai_screen_assistant_credential_context
        )

        render json: {
          thread_id: result.thread_id,
          reply: result.reply,
          blocked: result.blocked
        }, status: :ok
      end

      private

      def ai_screen_assistant_body
        base = params.key?(:chat) ? params.require(:chat) : params
        raw = base.to_unsafe_h.deep_symbolize_keys
        {
          message: raw[:message],
          thread_id: raw[:thread_id],
          screen_context: (raw[:screen_context] || {})
        }
      end

      def build_screen_context(h)
        h = h.stringify_keys
        AiScreenAssistant::ScreenContext.new(
          screen_id: h.fetch("screen_id"),
          route: h["route"],
          human_summary: h["human_summary"],
          structured_payload: h["structured_payload"] || {},
          recent_api_traces: h["recent_api_traces"] || [],
          allowed_intent_tags: h["allowed_intent_tags"] || []
        )
      end

      def ai_screen_assistant_credential_context
        nil
      end
    end
  end
end
