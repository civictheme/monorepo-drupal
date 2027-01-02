@p1 @civictheme @civictheme_snippet
Feature: Snippet render

  Background:
    Given the following "civictheme_page" content exists:
      | title                     | status | moderation_state |
      | [TEST] Page Snippets test | 1      | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |
      | [TEST] Topic 3 |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Snippets
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Snippets test" in the field "title":
      | field_c_p_title             | [TEST] Snippet list                           |
      | field_c_p_list_column_count | 4                                             |
      | field_c_p_list_link_above   | title: "View all snippets", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                             |
    And the following fields for the "civictheme_snippet" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Snippet list" in the field "field_c_p_title":
      | field_c_p_title   | Snippet title 1                       |
      | field_c_p_summary | Summary text  1                       |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_topics  | [TEST] Topic 1                        |
      | field_c_p_theme   | light                                 |
    And the following fields for the "civictheme_snippet" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Snippet list" in the field "field_c_p_title":
      | field_c_p_title   | Snippet title 2                       |
      | field_c_p_summary | Summary text 2                        |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_topics  | [TEST] Topic 2, [TEST] Topic 3        |
      | field_c_p_theme   | dark                                  |
    And the following fields for the "civictheme_snippet" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Snippet list" in the field "field_c_p_title":
      | field_c_p_title   | Snippet title 3                       |
      | field_c_p_summary | Summary text 3                        |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme   | dark                                  |
    And the following fields for the "civictheme_snippet" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Snippet list" in the field "field_c_p_title":
      | field_c_p_title | Snippet title 4                       |
      | field_c_p_link  | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme | dark                                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Snippets test"
    And I should see "[TEST] Snippet list"
    Then the link "View all snippets" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see 4 ".ct-snippet" elements
    And I should see 4 ".ct-snippet__title" elements
    And I should see 3 ".ct-snippet__summary" elements
    And I should see "Snippet title 1"
    And I should see "Snippet title 2"
    And I should see "Snippet title 3"
    And I should see "Snippet title 4"
    And I should see "[TEST] Topic 1"
    And I should see "[TEST] Topic 2"
    And I should see "[TEST] Topic 3"

  @security
  Scenario:XSS - Snippet
    Given the following "civictheme_page" content exists:
      | title                     | status | moderation_state |
      | [TEST] Page Snippets test | 1      | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |

    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Snippets test" in the field "title":
      | field_c_p_title             | [TEST] Snippet list                           |
      | field_c_p_list_column_count | 4                                             |
      | field_c_p_list_link_above   | title: "View all snippets", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                             |
    And the following fields for the "civictheme_snippet" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Snippet list" in the field "field_c_p_title":
      | field_c_p_title   | <script id="test-snippet--field_c_p_title">alert('[TEST] Snippet field_c_p_title')</script>                       |
      | field_c_p_summary | <script id="test-snippet--field_c_p_summary">alert('[TEST] Snippet field_c_p_summary')</script>                       |
      | field_c_p_link             | title: "<script id=\"test-snippet--field_c_p_link\">alert('field_c_p_link');</script>", uri: "https://example.com/link2" |
      | field_c_p_topics  | [TEST] Topic 1                        |
      | field_c_p_theme   | light                                 |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Snippets test"
    And I should see an ".ct-snippet" element
    And I should not see an "script#test-snippet--field_c_p_title" element
    And I should see "alert('[TEST] Snippet field_c_p_title')"
    And I should not see an "script#test-snippet--field_c_p_summary" element
    And I should see "alert('[TEST] Snippet field_c_p_summary')"
    And I should not see an "script#test-snippet--field_c_p_link" element
    # We do not show the link text within the component only url is used.
    And I should not see "alert('field_c_p_link')"
