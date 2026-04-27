# frozen_string_literal: true

require "rails/generators"
require "rails/generators/migration"

module AiScreenAssistant
  module Generators
    class InstallGenerator < Rails::Generators::Base
      include Rails::Generators::Migration

      source_root File.expand_path("templates", __dir__)

      def copy_migration
        migration_template "migration.rb.erb", "db/migrate/create_ai_screen_assistant_tables.rb"
      end

      def copy_initializer
        template "initializer.rb.tt", "config/initializers/ai_screen_assistant.rb"
      end
    end
  end
end
