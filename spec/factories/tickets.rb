FactoryBot.define do
  factory :ticket do
    subject { Faker::Lorem.sentence(word_count: 5) }
    status { 'open' }
    association :user

    trait :with_assignee do
      association :assignee, factory: :user
    end

    trait :with_comments do
      transient do
        comments_count { 3 }
      end

      after(:create) do |ticket, evaluator|
        create_list(:comment, evaluator.comments_count, ticket: ticket)
      end
    end

    trait :with_tags do
      transient do
        tags_count { 2 }
      end

      after(:create) do |ticket, evaluator|
        create_list(:tag, evaluator.tags_count, tickets: [ticket])
      end
    end
  end
end