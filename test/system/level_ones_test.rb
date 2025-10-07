require "application_system_test_case"

class LevelOnesTest < ApplicationSystemTestCase
  setup do
    @level_one = level_ones(:one)
  end

  test "visiting the index" do
    visit level_ones_url
    assert_selector "h1", text: "Level ones"
  end

  test "should create level one" do
    visit level_ones_url
    click_on "New level one"

    click_on "Create Level one"

    assert_text "Level one was successfully created"
    click_on "Back"
  end

  test "should update Level one" do
    visit level_one_url(@level_one)
    click_on "Edit this level one", match: :first

    click_on "Update Level one"

    assert_text "Level one was successfully updated"
    click_on "Back"
  end

  test "should destroy Level one" do
    visit level_one_url(@level_one)
    accept_confirm { click_on "Destroy this level one", match: :first }

    assert_text "Level one was successfully destroyed"
  end
end
