# frozen_string_literal: true

require "test_helper"

class ActiveRecordStoreTest < Minitest::Test
  def setup
    @store = AiScreenAssistant::Rails::ActiveRecordStore.new
  end

  def test_create_append_export
    tid = @store.create_thread(metadata: { "x" => 1 })
    @store.append_message(tid, "user", "hi")
    @store.append_message(tid, "assistant", "hello")
    assert_equal 2, @store.messages(tid).size
    refute_empty @store.export_thread_jsonl(tid)
  end
end
