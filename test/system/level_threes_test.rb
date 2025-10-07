require "application_system_test_case"

class LevelThreesTest < ApplicationSystemTestCase
  setup do
    @level_three = level_threes(:one)
  end

  test "visiting the index" do
    visit level_threes_url
    assert_selector "h1", text: "Level threes"
  end

  test "should create level three" do
    visit level_threes_url
    click_on "New level three"

    click_on "Create Level three"

    assert_text "Level three was successfully created"
    click_on "Back"
  end

  test "should update Level three" do
    visit level_three_url(@level_three)
    click_on "Edit this level three", match: :first

    click_on "Update Level three"

    assert_text "Level three was successfully updated"
    click_on "Back"
  end

  test "should destroy Level three" do
    visit level_three_url(@level_three)
    accept_confirm { click_on "Destroy this level three", match: :first }

    assert_text "Level three was successfully destroyed"
  end
end
