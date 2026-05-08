require "test_helper"

class GenerationSettingsControllerTest < ActionDispatch::IntegrationTest
  test "should get edit" do
    get generation_settings_edit_url
    assert_response :success
  end

  test "should get update" do
    get generation_settings_update_url
    assert_response :success
  end
end
