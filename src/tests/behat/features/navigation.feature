@p0 @civictheme @navigation
Feature: Navigation

  Background:
    Given no 'Footer' menu_links:
      | title                       | enabled | uri                 |
      | [TEST] External Footer link | 1       | https://example.com |
      | <script id="xss-menu-link--footer">alert('XSS Footer Menu Link');</script> | 1       | https://example.com |
      | <script id="xss-menu-link--primary-navigation">alert('XSS Primary Navigation Menu Link');</script> | 1       | https://example.com |
      | <script id="xss-menu-link--secondary-navigation">alert('XSS Secondary Navigation Menu Link');</script> | 1       | https://example.com |


    Given no 'Primary Navigation' menu_links:
      | title                        | enabled | uri                 |
      | [TEST] External Primary link | 1       | https://example.com |
      | [TEST] Cascade child         | 1       | internal:/          |
      | [TEST] Cascade parent        | 1       | internal:/          |
    Given no 'Secondary Navigation' menu_links:
      | title                          | enabled | uri                 |
      | [TEST] External Secondary link | 1       | https://example.com |

  @api @basetheme
  Scenario: External menu links open in a new tab.
    Given "civictheme_page" content:
      | title                | status | field_c_n_hide_sidebar | moderation_state |
      | [TEST] Page Internal | 1      | 0                      | published        |
    And 'Footer' menu_links:
      | title                       | enabled | uri                 |
      | [TEST] External Footer link | 1       | https://example.com |
    And 'Primary Navigation' menu_links:
      | title                        | enabled | uri                 |
      | [TEST] External Primary link | 1       | https://example.com |
    And 'Secondary Navigation' menu_links:
      | title                          | enabled | uri                 |
      | [TEST] External Secondary link | 1       | https://example.com |

    When I visit civictheme_page "[TEST] Page Internal"
    And I should see the '.ct-secondary-navigation a[href="https://example.com"]' element with the "target" attribute set to '_blank'
    And I should see the '.ct-primary-navigation a[href="https://example.com"]' element with the "target" attribute set to '_blank'
    And I should see the '.ct-side-navigation a[href="https://example.com"]' element with the "target" attribute set to '_blank'

  @api
  Scenario: Mobile navigation blocks are provisioned.
    Given I am an anonymous user
    When I go to homepage
    Then I should see an ".ct-mobile-navigation__top-menu-wrapper" element
    Then I should see an ".ct-mobile-navigation__bottom-menu-wrapper" element

  @api @security
  Scenario:XSS - Subject Card
    Given "civictheme_page" content:
      | title                | status | field_c_n_hide_sidebar | moderation_state |
      | [TEST] XSS Test Page | 1      | 0                      | published        |
    And 'Footer' menu_links:
      | title                       | enabled | uri                 |
      | <script id="xss-menu-link--footer">alert('XSS Footer Menu Link');</script> | 1       | internal:/internal-test |
    And 'Primary Navigation' menu_links:
      | title                        | enabled | uri                 |
      | <script id="xss-menu-link--primary-navigation">alert('XSS Primary Navigation Menu Link');</script> | 1       | internal:/internal-test |
    And 'Secondary Navigation' menu_links:
      | title                          | enabled | uri                 |
      | <script id="xss-menu-link--secondary-navigation">alert('XSS Secondary Navigation Menu Link');</script> | 1       | internal:/internal-test |

    When I visit "civictheme_page" "[TEST] XSS Test Page"
    And I should not see an "script#xss-menu-link--primary-navigation" element
    And I should see the text "alert('XSS Primary Navigation Menu Link')"
    And I should not see an "script#xss-menu-link--secondary-navigation" element
    And I should see the text "alert('XSS Secondary Navigation Menu Link')"
    And I should not see an "script#xss-menu-link--footer" element
    And I should see the text "alert('XSS Footer Menu Link')"

  @api
  Scenario: Primary navigation can be displayed as a cascade.
    Given 'Primary Navigation' menu_links:
      | title                        | enabled | uri                     | expanded |
      | [TEST] Cascade parent        | 1       | internal:/              | 1        |
    And 'Primary Navigation' menu_links:
      | title                        | enabled | uri                     | expanded | parent                |
      | [TEST] Cascade child         | 1       | internal:/              | 1        | [TEST] Cascade parent |
    And I am logged in as a user with the "Site Administrator" role
    When I visit current theme settings page
    And I select "cascade" from "components[navigation][primary_navigation][dropdown]"
    And I fill in "components[navigation][primary_navigation][dropdown_cascade_levels]" with "2"
    And I press "Save configuration"
    Then I should see the text "The configuration options have been saved."

    When I go to homepage
    Then I should see an ".ct-primary-navigation.ct-navigation--cascade .ct-cascading-navigation.ct-cascading-navigation--levels-2" element
    And I should see an ".ct-cascading-navigation__menu-item[data-collapsible] > button.ct-cascading-navigation__menu-link" element
    And I should see an ".ct-cascading-navigation__dropdown .ct-cascading-navigation__list--level-1" element
    And I should see an "[data-cascading-navigation-overlay]" element

    # Restore default settings.
    When I visit current theme settings page
    And I select "drawer" from "components[navigation][primary_navigation][dropdown]"
    And I press "Save configuration"
    Then I should see the text "The configuration options have been saved."

