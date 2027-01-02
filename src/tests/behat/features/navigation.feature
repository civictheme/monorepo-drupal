@p0 @civictheme @navigation
Feature: Navigation

  Background:
    Given the following menu links do not exist in the menu 'Footer':
      | title                       | enabled | uri                 |
      | [TEST] External Footer link | 1       | https://example.com |
      | <script id="xss-menu-link--footer">alert('XSS Footer Menu Link');</script> | 1       | https://example.com |
      | <script id="xss-menu-link--primary-navigation">alert('XSS Primary Navigation Menu Link');</script> | 1       | https://example.com |
      | <script id="xss-menu-link--secondary-navigation">alert('XSS Secondary Navigation Menu Link');</script> | 1       | https://example.com |


    Given the following menu links do not exist in the menu 'Primary Navigation':
      | title                        | enabled | uri                 |
      | [TEST] External Primary link | 1       | https://example.com |
    Given the following menu links do not exist in the menu 'Secondary Navigation':
      | title                          | enabled | uri                 |
      | [TEST] External Secondary link | 1       | https://example.com |

  @basetheme
  Scenario: External menu links open in a new tab.
    Given the following "civictheme_page" content exists:
      | title                | status | field_c_n_hide_sidebar | moderation_state |
      | [TEST] Page Internal | 1      | 0                      | published        |
    And the following menu links exist in the menu 'Footer':
      | title                       | enabled | uri                 |
      | [TEST] External Footer link | 1       | https://example.com |
    And the following menu links exist in the menu 'Primary Navigation':
      | title                        | enabled | uri                 |
      | [TEST] External Primary link | 1       | https://example.com |
    And the following menu links exist in the menu 'Secondary Navigation':
      | title                          | enabled | uri                 |
      | [TEST] External Secondary link | 1       | https://example.com |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Internal"
    And the element '.ct-secondary-navigation a[href="https://example.com"]' with the attribute "target" and the value '_blank' should exist
    And the element '.ct-primary-navigation a[href="https://example.com"]' with the attribute "target" and the value '_blank' should exist
    And the element '.ct-side-navigation a[href="https://example.com"]' with the attribute "target" and the value '_blank' should exist

  Scenario: Mobile navigation blocks are provisioned.
    Given I am an anonymous user
    When I go to homepage
    Then I should see an ".ct-mobile-navigation__top-menu-wrapper" element
    Then I should see an ".ct-mobile-navigation__bottom-menu-wrapper" element

  @security
  Scenario:XSS - Subject Card
    Given the following "civictheme_page" content exists:
      | title                | status | field_c_n_hide_sidebar | moderation_state |
      | [TEST] XSS Test Page | 1      | 0                      | published        |
    And the following menu links exist in the menu 'Footer':
      | title                       | enabled | uri                 |
      | <script id="xss-menu-link--footer">alert('XSS Footer Menu Link');</script> | 1       | internal:/internal-test |
    And the following menu links exist in the menu 'Primary Navigation':
      | title                        | enabled | uri                 |
      | <script id="xss-menu-link--primary-navigation">alert('XSS Primary Navigation Menu Link');</script> | 1       | internal:/internal-test |
    And the following menu links exist in the menu 'Secondary Navigation':
      | title                          | enabled | uri                 |
      | <script id="xss-menu-link--secondary-navigation">alert('XSS Secondary Navigation Menu Link');</script> | 1       | internal:/internal-test |

    When I visit the "civictheme_page" content page with the title "[TEST] XSS Test Page"
    And I should not see an "script#xss-menu-link--primary-navigation" element
    And I should see "alert('XSS Primary Navigation Menu Link')"
    And I should not see an "script#xss-menu-link--secondary-navigation" element
    And I should see "alert('XSS Secondary Navigation Menu Link')"
    And I should not see an "script#xss-menu-link--footer" element
    And I should see "alert('XSS Footer Menu Link')"
