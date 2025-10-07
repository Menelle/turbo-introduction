require "application_system_test_case"

class LevelTwosTest < ApplicationSystemTestCase
  setup do
    @level_two = level_twos(:one)
  end

  test "visiting the index" do
    visit level_twos_url
    assert_selector "h1", text: "Level twos"
  end

  test "should create level two" do
    visit level_twos_url
    click_on "New level two"

    click_on "Create Level two"

    assert_text "Level two was successfully created"
    click_on "Back"
  end

  test "should update Level two" do
    visit level_two_url(@level_two)
    click_on "Edit this level two", match: :first

    click_on "Update Level two"

    assert_text "Level two was successfully updated"
    click_on "Back"
  end

  test "should destroy Level two" do
    visit level_two_url(@level_two)
    accept_confirm { click_on "Destroy this level two", match: :first }

    assert_text "Level two was successfully destroyed"
  end
end
