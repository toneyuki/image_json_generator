require "test_helper"

class GenerationSettingsControllerTest < ActionDispatch::IntegrationTest

  test "should get edit" do
    get edit_generation_setting_url

    assert_response :success
  end

  test "should update generation setting" do
    patch generation_setting_url,
      params: {
        generation_setting: {
          image_width: 128,
          image_height: 128,
          prompt: "test"
        }
      }

    assert_redirected_to edit_generation_setting_url
  end
end