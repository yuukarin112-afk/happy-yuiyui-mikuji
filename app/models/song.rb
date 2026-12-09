class Song < ApplicationRecord
  validates :title, presence: true
  validates :youtube_music_url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }
end
