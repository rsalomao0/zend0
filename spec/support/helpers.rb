module Helpers
  def count_queries(&block)
    count = 0

    callback = lambda do |_name, _start, _finish, _id, payload|
      next if payload[:name] == "SCHEMA"
      next if payload[:sql]&.match?(/\A(?:BEGIN|COMMIT|ROLLBACK)/i)

      count += 1
    end

    ActiveSupport::Notifications.subscribed(callback, "sql.active_record", &block)

    count
  end
end

RSpec.configure do |config|
  config.include Helpers
end