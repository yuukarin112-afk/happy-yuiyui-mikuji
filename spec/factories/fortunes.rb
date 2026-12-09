FactoryBot.define do
  factory :fortune do
    sequence(:name) { |n| "大吉#{n}" }
  end
end
