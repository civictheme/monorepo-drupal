@homepage @smoke
Feature: Homepage

  Ensure that homepage is displayed as expected.

  Scenario: Anonymous user visits homepage
    Given I go to the homepage
    And the path should be "<front>"
    Then I save screenshot

  @javascript
  Scenario: Anonymous user visits homepage
    Given I go to the homepage
    And the path should be "<front>"
    Then I save screenshot
