# ai_screen_assistant-rails

**Source:** [github.com/pankajprajapat/ai_screen_assistant-rails](https://github.com/pankajprajapat/ai_screen_assistant-rails)

Rails integration for [`ai_screen_assistant`](https://github.com/pankajprajapat/ai_screen_assistant): **ActiveRecord-backed conversation store**, **Engine**, and a **controller concern** for JSON chat endpoints.

## Install

```ruby
gem "ai_screen_assistant"
gem "ai_screen_assistant-rails"
```

Run the generator (migration + initializer stub):

```bash
rails g ai_screen_assistant:install
rails db:migrate
```

## ActiveRecord store

Use `AiScreenAssistant::Rails::ActiveRecordStore.new` as the `store:` for `ChatOrchestrator`. Tables: `ai_screen_assistant_conversations`, `ai_screen_assistant_messages`.

## Controller concern

```ruby
class Api::AssistantController < ApplicationController
  include AiScreenAssistant::Rails::ChatEndpoint
  self.ai_screen_assistant_orchestrator = Rails.application.config.x.ai_screen_assistant.orchestrator

  def create
    ai_screen_assistant_respond
  end
end
```

Override `ai_screen_assistant_credential_context` in your controller to return `AiScreenAssistant::CredentialContext.new(user_id: current_user.id)` for custom resolvers.

### JSON body

Top-level or under `chat` key:

```json
{
  "message": "What is the order status?",
  "thread_id": null,
  "screen_context": {
    "screen_id": "orders/99",
    "route": "/orders/99",
    "human_summary": "Order 99 is Ready for pickup",
    "structured_payload": { "status": "ready" },
    "recent_api_traces": ["GET /api/orders/99 -> 200"],
    "allowed_intent_tags": ["order", "ready"]
  }
}
```

## Security

Use strong authentication on the controller, rate limits (`rack-attack`), and never expose provider API keys to the client. See the [core gem README](https://github.com/pankajprajapat/ai_screen_assistant/blob/main/README.md) for the threat model.
