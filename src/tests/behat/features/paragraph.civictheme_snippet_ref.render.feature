@p0 @civictheme @civictheme_snippet_ref
Feature: Navigation reference card render

  Background:
    Given the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |
      | [TEST] Topic 3 |

    And the following "civictheme_page" content exists:
      | title                      | status | field_c_n_summary | field_c_n_topics               | moderation_state |
      | [TEST] Page with container | 1      |                   |                                | published        |
      | [TEST] Referenced Page 1   | 1      | Summary 1         | [TEST] Topic 1                 | published        |
      | [TEST] Referenced Page 2   | 1      | Summary 2         | [TEST] Topic 2, [TEST] Topic 3 | published        |

  Scenario: Anonymous user can view Navigation reference card
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page with container" in the field "title":
      | field_c_p_title             | [TEST] Reference list title |
      | field_c_p_list_column_count | 3                           |
      | field_c_p_list_fill_width   | 0                           |
    And the following fields for the "civictheme_snippet_ref" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Reference list title" in the field "field_c_p_title":
      | field_c_p_reference | [TEST] Referenced Page 1 |
      | field_c_p_theme     | light                    |
    And the following fields for the "civictheme_snippet_ref" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Reference list title" in the field "field_c_p_title":
      | field_c_p_reference | [TEST] Referenced Page 2 |
      | field_c_p_theme     | dark                     |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with container"
    And I should see "[TEST] Reference list title"
    And I should see 1 ".ct-list" elements
    And I should see 2 ".ct-snippet" elements
    And I should see 1 ".ct-snippet.ct-theme-light" elements
    And I should see 1 ".ct-snippet.ct-theme-dark" elements
    And I should see 2 ".ct-snippet__title" elements
    And I should see 2 ".ct-snippet__summary" elements
    And I should see 2 ".ct-snippet__title-link" elements
    And I should see 2 ".ct-snippet__tags" elements
    And I should see "[TEST] Referenced Page 1"
    And I should see "Summary 1"
    And I should see "[TEST] Topic 1"
    And I should see "[TEST] Referenced Page 2"
    And I should see "Summary 2"
    And I should see "[TEST] Topic 2"
    And I should see "[TEST] Topic 3"
