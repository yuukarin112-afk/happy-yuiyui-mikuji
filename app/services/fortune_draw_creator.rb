class FortuneDrawCreator
  def initialize(user:, drawn_on: Date.current)
    @user = user
    @drawn_on = drawn_on
  end

  def call
    @user.fortune_draws.create!(
      fortune: pick_random(Fortune),
      song: pick_random(Song),
      charm: pick_random(Charm),
      drawn_on: @drawn_on
    )
  end

  private

  def pick_random(relation)
    relation.order(Arel.sql("RANDOM()")).first
  end
end
