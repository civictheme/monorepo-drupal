@login @smoke
Feature: Login

  Ensure that user can login.

  Scenario: Administrator user logs in
    Given I am logged in as a user with the permissions "administer site configuration, access administration pages"
    When I go to "admin"
    Then I save screenshot

  @javascript
  Scenario: Administrator user logs in
    Given I am logged in as a user with the permissions "administer site configuration, access administration pages"
    When I go to "admin"
    Then I save screenshot
