@p1 @civitheme @block_type @block_civictheme_social_links

Feature: Social Links Block Render
  Background:
    Given the following managed files exist:
      | filename         | uri                                       | path             |
      | test_svg.svg     | public://civictheme_test/test_svg.svg     | test_svg.svg     |
      | test_xss_svg.svg | public://civictheme_test/test_xss_svg.svg | test_xss_svg.svg |

    And the following "civictheme_icon" media exist:
      | name                       | field_c_m_icon   | moderation_state |
      | [TEST] CivicTheme Icon     | public://civictheme_test/test_svg.svg | published        |
      | [TEST] CivicTheme XSS Icon | public://civictheme_test/test_xss_svg.svg | published        |

    Given the following "civictheme_social_links" content blocks exist:
      | info            | status | moderation_state |
      | Social Link 1   | 1      | published        |
      | XSS Social Link | 1      | published        |
    And the following fields for the "civictheme_social_icon" paragraph exist in the field "field_c_b_social_icons" within the "civictheme_social_links" "block_content" entity with the value "Social Link 1" in the field "info":
      | field_c_p_icon                 | [TEST] CivicTheme Icon                |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com/test2" |
    And the following fields for the "civictheme_social_icon" paragraph exist in the field "field_c_b_social_icons" within the "civictheme_social_links" "block_content" entity with the value "XSS Social Link" in the field "info":
      | field_c_p_icon                 | [TEST] CivicTheme XSS Icon            |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com/test" |
    Given the instance of the block "Social Link 1" with the following configuration exists:
      | label         | [TEST] Social Link 1 |
      | display_label | 0                    |
      | region        | header_top_1         |
      | status        | 1                    |
    Given the instance of the block "XSS Social Link" with the following configuration exists:
      | label         | [TEST] XSS Social Link |
      | display_label | 0                      |
      | region        | header_top_1           |
      | status        | 1                      |
    And the cache has been cleared

  @security
  Scenario: CivicTheme social links appear as expected
    Given I am an anonymous user
    When I visit "/"
    # Check embedded parts of SVG.
    Then I should see an "svg.ct-icon g#Download-attachment-panel" element
    Then I should see an "svg.ct-icon g#test-xss-svg" element
    # Ensure embedded script in SVG not rendered.
    And I should not see an "script#test-svg--embedded" element
