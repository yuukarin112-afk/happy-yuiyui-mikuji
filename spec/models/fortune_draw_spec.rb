require "rails_helper"

RSpec.describe FortuneDraw, type: :model do
  describe "バリデーション" do
    it "有効な属性であれば保存できること" do
      expect(build(:fortune_draw)).to be_valid
    end

    it "同じユーザー・同じ日付の抽選履歴は重複して保存できないこと" do
      user = create(:user)
      create(:fortune_draw, user: user, drawn_on: Date.current)
      duplicate = build(:fortune_draw, user: user, drawn_on: Date.current)

      expect(duplicate).not_to be_valid
    end

    it "同じユーザーでも別の日付であれば保存できること" do
      user = create(:user)
      create(:fortune_draw, user: user, drawn_on: Date.current)
      next_day_draw = build(:fortune_draw, user: user, drawn_on: Date.tomorrow)

      expect(next_day_draw).to be_valid
    end
  end

  describe ".current_draw_date" do
    it "日本時間 6:59 時点では前日の日付を返すこと" do
      travel_to Time.zone.parse("2026-12-11 06:59:59 +09:00") do
        expect(described_class.current_draw_date).to eq(Date.new(2026, 12, 10))
      end
    end

    it "日本時間 7:00 時点では当日の日付を返すこと" do
      travel_to Time.zone.parse("2026-12-11 07:00:00 +09:00") do
        expect(described_class.current_draw_date).to eq(Date.new(2026, 12, 11))
      end
    end
  end
end
