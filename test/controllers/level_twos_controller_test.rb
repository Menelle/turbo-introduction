require "test_helper"

class LevelTwosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @level_two = level_twos(:one)
  end

  test "should get index" do
    get level_twos_url
    assert_response :success
  end

  test "should get new" do
    get new_level_two_url
    assert_response :success
  end

  test "should create level_two" do
    assert_difference("LevelTwo.count") do
      post level_twos_url, params: { level_two: {} }
    end

    assert_redirected_to level_two_url(LevelTwo.last)
  end

  test "should show level_two" do
    get level_two_url(@level_two)
    assert_response :success
  end

  test "should get edit" do
    get edit_level_two_url(@level_two)
    assert_response :success
  end

  test "should update level_two" do
    patch level_two_url(@level_two), params: { level_two: {} }
    assert_redirected_to level_two_url(@level_two)
  end

  test "should destroy level_two" do
    assert_difference("LevelTwo.count", -1) do
      delete level_two_url(@level_two)
    end

    assert_redirected_to level_twos_url
  end
end
