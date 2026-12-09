class FortuneDrawsController < ApplicationController
  before_action :authenticate_user!

  def create
    today = Date.current
    existing_draw = current_user.fortune_draws.find_by(drawn_on: today)

    if existing_draw
      redirect_to fortune_draw_path, notice: "今日のおみくじはすでに引いています💖"
      return
    end

    @fortune_draw = draw_for_user(today)
    redirect_to fortune_draw_path, notice: "今日のおみくじを引きました✨"
  rescue ActiveRecord::RecordNotUnique
    redirect_to fortune_draw_path, notice: "今日のおみくじはすでに引いています💖"
  end

  def show
    @fortune_draw = current_user.fortune_draws.includes(:fortune, :song, :charm).find_by(drawn_on: Date.current)
    return if @fortune_draw

    redirect_to root_path, alert: "まずは今日のおみくじを引いてみてくださいね🌸"
  end

  private

  def draw_for_user(drawn_on)
    fortune = Fortune.order(Arel.sql("RANDOM()")).first
    song = Song.order(Arel.sql("RANDOM()")).first
    charm = Charm.order(Arel.sql("RANDOM()")).first

    current_user.fortune_draws.create!(
      fortune: fortune,
      song: song,
      charm: charm,
      drawn_on: drawn_on
    )
  end
end
