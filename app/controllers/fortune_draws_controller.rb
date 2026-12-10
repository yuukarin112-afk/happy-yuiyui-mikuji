class FortuneDrawsController < ApplicationController
  before_action :authenticate_user!

  def create
    today = Date.current
    if current_user.fortune_draws.for_date(today).exists?
      redirect_to fortune_draw_path, notice: "今日のおみくじはすでに引いています💖"
      return
    end

    ::FortuneDrawCreator.new(user: current_user, drawn_on: today).call
    redirect_to fortune_draw_path, notice: "今日のおみくじを引きました✨"
  rescue ActiveRecord::RecordNotUnique
    redirect_to fortune_draw_path, notice: "今日のおみくじはすでに引いています💖"
  end

  def show
    @fortune_draw = current_user.fortune_draws.with_details.for_date(Date.current).first
    return if @fortune_draw

    redirect_to root_path, alert: "まずは今日のおみくじを引いてみてくださいね🌸"
  end
end
