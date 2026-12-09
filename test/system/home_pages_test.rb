require "application_system_test_case"

class HomePagesTest < ApplicationSystemTestCase
  test "トップページが表示される" do
    visit root_url
    assert_selector "h1"
  end
end
