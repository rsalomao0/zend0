FactoryBot.define do
  factory :comment do
    body { Faker::Lorem.paragraph }
    association :ticket
    association :user
  end
end