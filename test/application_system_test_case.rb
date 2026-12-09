require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]

  def after_teardown
    super
    Capybara.current_session.driver.browser.navigate.to("about:blank")
  rescue StandardError
    # Chrome 158 系でのリセット時エラーを回避
  end
end
