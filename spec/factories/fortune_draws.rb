FactoryBot.define do
  factory :fortune_draw do
    association :user
    association :fortune
    association :song
    association :charm
    drawn_on { Date.current }
  end
end
