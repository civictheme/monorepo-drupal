@p0 @civictheme @civictheme_theme_settings @civictheme_vertical_tabs_settings
Feature: Correct vertical tab does not focus on form validation

  @javascript
  Scenario: Validate vertical tab with an error is not selected on theme settings.
    Given I am logged in as a user with the role "Site Administrator"
    When I visit current theme settings page

    # Reset settings.
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

    And I scroll to an element with id "edit-components-footer"
    Then I click on the element ".vertical-tabs__menu-item a[href='#edit-components-footer']"
    And I fill in "Footer background image path" with "dummy-text"
    Then I click on the element ".vertical-tabs__menu-item a[href='#edit-components-navigation']"
    And I press "Save configuration"

    And I scroll to an element with id "edit-components-footer"
    And I should see an ".vertical-tabs__menu-item.is-selected a[href='#edit-components-footer']" element
    Then I should see "The file at provided path does not exist."
