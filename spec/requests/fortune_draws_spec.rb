require "rails_helper"

RSpec.describe "FortuneDraws", type: :request do
  let(:user) { create(:user) }

  before do
    Fortune.find_or_create_by!(name: "大吉")
    Song.find_or_create_by!(title: "秘密♡Melody") do |song|
      song.youtube_music_url = "https://music.youtube.com/watch?v=example"
    end
    Charm.find_or_create_by!(body: "小さな幸せを見つけよう")
    sign_in user
  end

  describe "POST /fortune_draw" do
    it "初回抽選で結果が作成され、同日の再抽選では増えないこと" do
      expect { post fortune_draw_path }.to change(FortuneDraw, :count).by(1)
      expect { post fortune_draw_path }.not_to change(FortuneDraw, :count)
    end
  end
end
