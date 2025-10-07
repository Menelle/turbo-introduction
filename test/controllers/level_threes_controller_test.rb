require "test_helper"

class LevelThreesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @level_three = level_threes(:one)
  end

  test "should get index" do
    get level_threes_url
    assert_response :success
  end

  test "should get new" do
    get new_level_three_url
    assert_response :success
  end

  test "should create level_three" do
    assert_difference("LevelThree.count") do
      post level_threes_url, params: { level_three: {} }
    end

    assert_redirected_to level_three_url(LevelThree.last)
  end

  test "should show level_three" do
    get level_three_url(@level_three)
    assert_response :success
  end

  test "should get edit" do
    get edit_level_three_url(@level_three)
    assert_response :success
  end

  test "should update level_three" do
    patch level_three_url(@level_three), params: { level_three: {} }
    assert_redirected_to level_three_url(@level_three)
  end

  test "should destroy level_three" do
    assert_difference("LevelThree.count", -1) do
      delete level_three_url(@level_three)
    end

    assert_redirected_to level_threes_url
  end
end
