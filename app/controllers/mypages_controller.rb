class MypagesController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
    @today_fortune_draw = current_user.fortune_draws
                                      .includes(:fortune, :song, :charm)
                                      .find_by(drawn_on: FortuneDraw.current_draw_date)
  end
end
