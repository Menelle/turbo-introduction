require "test_helper"

class LevelOnesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @level_one = level_ones(:one)
  end

  test "should get index" do
    get level_ones_url
    assert_response :success
  end

  test "should get new" do
    get new_level_one_url
    assert_response :success
  end

  test "should create level_one" do
    assert_difference("LevelOne.count") do
      post level_ones_url, params: { level_one: {} }
    end

    assert_redirected_to level_one_url(LevelOne.last)
  end

  test "should show level_one" do
    get level_one_url(@level_one)
    assert_response :success
  end

  test "should get edit" do
    get edit_level_one_url(@level_one)
    assert_response :success
  end

  test "should update level_one" do
    patch level_one_url(@level_one), params: { level_one: {} }
    assert_redirected_to level_one_url(@level_one)
  end

  test "should destroy level_one" do
    assert_difference("LevelOne.count", -1) do
      delete level_one_url(@level_one)
    end

    assert_redirected_to level_ones_url
  end
end
