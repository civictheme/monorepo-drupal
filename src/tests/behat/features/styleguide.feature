@p0 @civictheme @styleguide
Feature: Styleguide loads correctly

  Scenario: The CivicTheme styleguide loads correctly
    Given I am logged in as a user with the role "Administrator"
    When I go to "admin/appearance/styleguide"
    Then the response status code should be 200
