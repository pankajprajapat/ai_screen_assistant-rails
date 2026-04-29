# frozen_string_literal: true

lib = File.expand_path("lib", __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "ai_screen_assistant/rails/version"

Gem::Specification.new do |spec|
  spec.name = "ai_screen_assistant-rails"
  spec.version = AiScreenAssistant::Rails::VERSION
  spec.authors = ["pankajkumar.jec@gmail.com"]
  spec.summary = "Rails integration for ai_screen_assistant (ActiveRecord store, controller concern, install generator)"
  spec.homepage = "https://github.com/pankajprajapat/ai_screen_assistant-rails"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["source_code_uri"] = "https://github.com/pankajprajapat/ai_screen_assistant-rails"
  spec.metadata["changelog_uri"] = "https://github.com/pankajprajapat/ai_screen_assistant-rails/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(__dir__) do
    Dir["lib/**/*", "app/**/*", "README.md", "LICENSE.txt", "CHANGELOG.md"].select { |f| File.file?(f) }
  end
  spec.require_paths = ["lib"]

  spec.add_dependency "ai_screen_assistant", AiScreenAssistant::Rails::VERSION
  spec.add_dependency "rails", ">= 7.0", "< 9"

  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "sqlite3", ">= 1.4"
end
