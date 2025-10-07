require "test_helper"

class LevelFoursControllerTest < ActionDispatch::IntegrationTest
  setup do
    @level_four = level_fours(:one)
  end

  test "should get index" do
    get level_fours_url
    assert_response :success
  end

  test "should get new" do
    get new_level_four_url
    assert_response :success
  end

  test "should create level_four" do
    assert_difference("LevelFour.count") do
      post level_fours_url, params: { level_four: {} }
    end

    assert_redirected_to level_four_url(LevelFour.last)
  end

  test "should show level_four" do
    get level_four_url(@level_four)
    assert_response :success
  end

  test "should get edit" do
    get edit_level_four_url(@level_four)
    assert_response :success
  end

  test "should update level_four" do
    patch level_four_url(@level_four), params: { level_four: {} }
    assert_redirected_to level_four_url(@level_four)
  end

  test "should destroy level_four" do
    assert_difference("LevelFour.count", -1) do
      delete level_four_url(@level_four)
    end

    assert_redirected_to level_fours_url
  end
end
