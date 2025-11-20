require "application_system_test_case"

class ThesesTest < ApplicationSystemTestCase
  setup do
    @thesis = theses(:one)
  end

  test "visiting the index" do
    visit theses_url
    assert_selector "h1", text: "Theses"
  end

  test "should create thesis" do
    visit theses_url
    click_on "New thesis"

    fill_in "Advisor", with: @thesis.advisor_id
    fill_in "Description", with: @thesis.description
    fill_in "Status", with: @thesis.status
    fill_in "Thesis type", with: @thesis.thesis_type
    fill_in "Title", with: @thesis.title
    click_on "Create Thesis"

    assert_text "Thesis was successfully created"
    click_on "Back"
  end

  test "should update Thesis" do
    visit thesis_url(@thesis)
    click_on "Edit this thesis", match: :first

    fill_in "Advisor", with: @thesis.advisor_id
    fill_in "Description", with: @thesis.description
    fill_in "Status", with: @thesis.status
    fill_in "Thesis type", with: @thesis.thesis_type
    fill_in "Title", with: @thesis.title
    click_on "Update Thesis"

    assert_text "Thesis was successfully updated"
    click_on "Back"
  end

  test "should destroy Thesis" do
    visit thesis_url(@thesis)
    accept_confirm { click_on "Destroy this thesis", match: :first }

    assert_text "Thesis was successfully destroyed"
  end
end
