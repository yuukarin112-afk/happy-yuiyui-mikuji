class FortuneDraw < ApplicationRecord
  belongs_to :user
  belongs_to :fortune
  belongs_to :song
  belongs_to :charm

  validates :drawn_on, presence: true, uniqueness: { scope: :user_id }
end
