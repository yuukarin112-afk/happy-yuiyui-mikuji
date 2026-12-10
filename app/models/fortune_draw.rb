class FortuneDraw < ApplicationRecord
  RESET_HOUR = 7
  TIME_ZONE = "Asia/Tokyo".freeze

  belongs_to :user
  belongs_to :fortune
  belongs_to :song
  belongs_to :charm

  validates :drawn_on, presence: true, uniqueness: { scope: :user_id }

  scope :with_details, -> { includes(:fortune, :song, :charm) }
  scope :for_date, ->(date) { where(drawn_on: date) }

  def self.current_draw_date(time = Time.current)
    jst_time = time.in_time_zone(TIME_ZONE)
    date = jst_time.to_date
    jst_time.hour < RESET_HOUR ? date.yesterday : date
  end
end
