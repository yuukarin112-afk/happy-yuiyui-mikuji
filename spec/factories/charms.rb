FactoryBot.define do
  factory :charm do
    sequence(:body) { |n| "小さな幸せを見つけるおまじない#{n}" }
  end
end
