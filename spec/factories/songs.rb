FactoryBot.define do
  factory :song do
    sequence(:title) { |n| "秘密♡Melody#{n}" }
    youtube_music_url { "https://music.youtube.com/watch?v=example" }
  end
end
