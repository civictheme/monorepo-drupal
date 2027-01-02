@p1 @civictheme @content_type @civictheme_alert
Feature: CivicTheme Alert content type access

  Background:
    Given the following "civictheme_alert" content exists:
      | title                                      | status | moderation_state |
      | [TEST] Test Published CivicTheme Alert 1   | 1      | published        |
      | [TEST] Test Unpublished CivicTheme Alert 1 | 0      | draft            |

  Scenario Outline: CivicTheme alert content type access
    Given I am logged in as a user with the role "<role>"

    When I go to "node/add/civictheme_alert"
    Then the response status code should be <add>

    When I visit the "civictheme_alert" content page with the title "[TEST] Test Published CivicTheme Alert 1"
    Then the response status code should be <view>

    When I visit the "civictheme_alert" content page with the title "[TEST] Test Unpublished CivicTheme Alert 1"
    Then the response status code should be <view_unpublished>

    When I visit the "civictheme_alert" content edit page with the title "[TEST] Test Published CivicTheme Alert 1"
    Then the response status code should be <edit>

    When I visit the "civictheme_alert" content delete page with the title "[TEST] Test Published CivicTheme Alert 1"
    And the response status code should be <delete>

    Examples:
      | role                          | view | view_unpublished | add | edit | delete |
      | authenticated user            | 200  | 403              | 403 | 403  | 403    |
      | civictheme_content_author     | 200  | 200              | 200 | 200  | 200    |
      | civictheme_content_approver   | 200  | 200              | 403 | 403  | 403    |
      | civictheme_site_administrator | 200  | 200              | 200 | 200  | 200    |

  Scenario: CivicTheme alert content type access anonymous user
    Given I am an anonymous user
    When I go to "node/add/civictheme_alert"
    Then the response status code should be 403

    When I visit the "civictheme_alert" content page with the title "[TEST] Test Published CivicTheme Alert 1"
    Then the response status code should be 200

    When I visit the "civictheme_alert" content page with the title "[TEST] Test Unpublished CivicTheme Alert 1"
    Then the response status code should be 403

    When I visit the "civictheme_alert" content edit page with the title "[TEST] Test Published CivicTheme Alert 1"
    Then the response status code should be 403

    When I visit the "civictheme_alert" content delete page with the title "[TEST] Test Published CivicTheme Alert 1"
    And the response status code should be 403

