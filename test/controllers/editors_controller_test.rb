# test/controllers/editors_controller_test.rb
require "test_helper"

class EditorsControllerTest < ActionDispatch::IntegrationTest
  test "should get editor" do
    get editor_url
    assert_response :success
  end
end
