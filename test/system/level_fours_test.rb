require "application_system_test_case"

class LevelFoursTest < ApplicationSystemTestCase
  setup do
    @level_four = level_fours(:one)
  end

  test "visiting the index" do
    visit level_fours_url
    assert_selector "h1", text: "Level fours"
  end

  test "should create level four" do
    visit level_fours_url
    click_on "New level four"

    click_on "Create Level four"

    assert_text "Level four was successfully created"
    click_on "Back"
  end

  test "should update Level four" do
    visit level_four_url(@level_four)
    click_on "Edit this level four", match: :first

    click_on "Update Level four"

    assert_text "Level four was successfully updated"
    click_on "Back"
  end

  test "should destroy Level four" do
    visit level_four_url(@level_four)
    accept_confirm { click_on "Destroy this level four", match: :first }

    assert_text "Level four was successfully destroyed"
  end
end
