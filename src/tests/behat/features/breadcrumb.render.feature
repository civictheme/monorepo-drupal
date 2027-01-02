@p1 @civictheme @breadcrumb
Feature: Breadcrumb render

  Background:
    Given the following "civictheme_page" content exists:
      | title                              | status | moderation_state |
      | [TEST] Page breadcrumb parent test | 1      | published        |
      | [TEST] Page breadcrumb test        | 1      | published        |

  Scenario: CivicTheme breadcrumb component shows the name of the parent item on desktop and mobile.
    Given I am logged in as a user with the role "Site Administrator"
    When I visit the "civictheme_page" content edit page with the title "[TEST] Page breadcrumb parent test"
    And I uncheck "Generate automatic URL alias"
    Then I fill in the following:
      | edit-path-0-alias | /test-breadcrumb-parent |
    And I press "Save"
    Then I visit the "civictheme_page" content edit page with the title "[TEST] Page breadcrumb test"
    And I uncheck "Generate automatic URL alias"
    Then I fill in the following:
      | edit-path-0-alias | /test-breadcrumb-parent/breadcrumb-test |
    And I press "Save"
    When I visit "/test-breadcrumb-parent/breadcrumb-test"
    Then the link "[TEST] Page breadcrumb parent test" with the href "/test-breadcrumb-parent" within the element "nav.ct-breadcrumb .ct-item-list.hide-m" should exist
    And  the link "[TEST] Page breadcrumb parent test" with the href "/test-breadcrumb-parent" within the element "nav.ct-breadcrumb .ct-item-list.show-m-flex" should exist
    And I should see "[TEST] Page breadcrumb test" in the ".ct-breadcrumb .ct-item-list.show-m-flex" element

  @security
  Scenario: XSS - Ensure banner correctly filters breadcrumbs
    Given the following "civictheme_page" content exists:
      | title                                                       | status | path          | moderation_state | nid    |
      | <script id="test-xss-parent">alert('parent alert')</script> | 1      | /parent       | published        | 988882 |
      | <script id="test-xss-child">alert('child alert')</script>   | 1      | /parent/child | published        | 988883 |
    Given I am logged in as a user with the role "administrator"
    When I visit "/node/988883"
    Then I should not see an "script#test-xss-parent" element
    Then I should not see an "script#test-xss-child" element
    And I should see "child alert" in the ".ct-breadcrumb" element
