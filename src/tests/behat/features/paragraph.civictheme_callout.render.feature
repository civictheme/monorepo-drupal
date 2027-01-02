@p1 @civictheme @civictheme_callout
Feature: Callout render

  Background:
    Given the following "civictheme_page" content exists:
      | title                    | status | moderation_state |
      | [TEST] Page callout test | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with callout light
    Given I am an anonymous user
    And the following fields for the "civictheme_callout" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page callout test" in the field "title":
      | field_c_p_title          | [TEST] callout title                                                                               |
      | field_c_p_theme          | light                                                                                              |
      | field_c_p_content:value  | Content text                                                                                       |
      | field_c_p_content:format | civictheme_rich_text                                                                               |
      | field_c_p_links          | title: "[TEST] link 1", uri: "https://example.com/link1"; title: "[TEST] link 11", uri: "https://example.com/link11" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page callout test"
    Then I should see an ".ct-callout" element
    And I should see an ".ct-callout.ct-theme-light" element
    And I should not see an ".ct-callout.ct-theme-dark" element
    And I should see an ".ct-callout__title" element
    And I should see an ".ct-callout__content" element
    And I should see an ".ct-callout__links" element
    And I should see "[TEST] callout title"
    And the link "[TEST] link 1" with the href "https://example.com/link1" within the element '.ct-callout__links' should exist
    And the link "[TEST] link 11" with the href "https://example.com/link11" within the element '.ct-callout__links' should exist

  Scenario: CivicTheme page content type page can be viewed by anonymous with callout dark
    Given I am an anonymous user
    And the following fields for the "civictheme_callout" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page callout test" in the field "title":
      | field_c_p_title   | [TEST] callout title                                                                               |
      | field_c_p_theme   | dark                                                                                               |
      | field_c_p_content | Content text                                                                                       |
      | field_c_p_links   | title: "[TEST] link 1", uri: "https://example.com/link1"; title: "[TEST] link 11", uri: "https://example.com/link11" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page callout test"
    Then I should see an ".ct-callout" element
    And I should see an ".ct-callout.ct-theme-dark" element
    And I should not see an ".ct-callout.ct-theme-light" element
    And I should see an ".ct-callout__title" element
    And I should see an ".ct-callout__content" element
    And I should see an ".ct-callout__links" element
    And I should see "[TEST] callout title"
    And the link "[TEST] link 1" with the href "https://example.com/link1" within the element '.ct-callout__links' should exist
    And the link "[TEST] link 11" with the href "https://example.com/link11" within the element '.ct-callout__links' should exist

  @security
  Scenario:XSS - Callout
    Given I am an anonymous user
    And the following fields for the "civictheme_callout" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page callout test" in the field "title":
      | field_c_p_title          | <script id="test-callout--field_c_p_title">alert('[TEST] Callout field_c_p_title')</script>                                                                               |
      | field_c_p_theme          | light                                                                                              |
      | field_c_p_content:value  | <script id="test-callout--field_c_p_content">alert('[TEST] Callout field_c_p_content')</script>                                                                                       |
      | field_c_p_content:format | civictheme_rich_text                                                                               |
      | field_c_p_links          | title: "<script id=\"test-callout--field_c_p_link--0\">alert('field_c_p_link--0');</script>", uri: "https://example.com/link1"; title: "<script id=\"test-callout--field_c_p_link--1\">alert('field_c_p_link--1');</script>", uri: "https://example.com/link11" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page callout test"
    Then I should see an ".ct-callout" element
    And I should see an ".ct-callout.ct-theme-light" element
    And I should see an ".ct-callout__title" element
    And I should not see an "script#test-callout--field_c_p_title" element
    And I should see "alert('[TEST] Callout field_c_p_title')"
    And I should see an ".ct-callout__content" element
    And I should not see an "script#test-callout--field_c_p_content" element
    And I should see "alert('[TEST] Callout field_c_p_content')"
    And I should not see an "script#test-callout--field_c_p_link--0" element
    And I should see "field_c_p_link--0"
    And I should not see an "script#test-callout--field_c_p_link--1" element
    And I should see "field_c_p_link--1"
