# test/controllers/presets_controller_test.rb
require "test_helper"

class PresetsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get presets_url
    assert_response :success
  end
end
