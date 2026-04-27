# frozen_string_literal: true

require "bundler/setup"
require "minitest/autorun"
require "sqlite3"
require "active_record"

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")

ActiveRecord::Schema.define(version: 1) do
  create_table :ai_screen_assistant_conversations do |t|
    t.string :external_thread_id, null: false
    t.json :metadata, null: false, default: {}
    t.timestamps
  end
  add_index :ai_screen_assistant_conversations, :external_thread_id, unique: true

  create_table :ai_screen_assistant_messages do |t|
    t.references :conversation, null: false, foreign_key: { to_table: :ai_screen_assistant_conversations }
    t.string :role, null: false
    t.text :content, null: false
    t.json :metadata, null: false, default: {}
    t.timestamps
  end
end

class ApplicationRecord < ActiveRecord::Base
  self.abstract_class = true
end

require "ai_screen_assistant"
require_relative "../app/models/ai_screen_assistant/rails/conversation"
require_relative "../app/models/ai_screen_assistant/rails/message"
require_relative "../lib/ai_screen_assistant/rails/stores/active_record_store"
