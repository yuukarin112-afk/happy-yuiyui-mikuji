require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]

  def teardown
    Capybara.current_session.driver.browser.navigate.to("about:blank")
    super
  rescue StandardError
    super
  end
end
