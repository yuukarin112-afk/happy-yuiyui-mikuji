require "rails_helper"

RSpec.describe "Mypages", type: :request do
  describe "GET /mypage" do
    it "未ログインの場合はログイン画面へリダイレクトされること" do
      get mypage_path
      expect(response).to redirect_to(new_user_session_path)
    end

    it "ログイン中の場合はマイページが表示されること" do
      user = create(:user, name: "ゆうか")
      sign_in user

      get mypage_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("ゆうか")
    end
  end
end
