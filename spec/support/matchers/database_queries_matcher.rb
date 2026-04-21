RSpec::Matchers.define :make_database_queries do |expected|
  supports_block_expectations

  match do |block|
    query_count = count_queries(&block)

    @actual_count = query_count

    if expected.is_a?(Range)
      expected.include?(query_count)
    else
      query_count == expected
    end
  end

  failure_message do
    if expected.is_a?(Range)
      "expected #{expected} queries, but got #{@actual_count}"
    else
      "expected exactly #{expected} queries, but got #{@actual_count}"
    end
  end

  def count_queries(&block)
    count = 0
    counter = ->(*, **) { count += 1 }

    ActiveSupport::Notifications.subscribed(counter, 'sql.active_record') do
      block.call
    end

    count
  end
end