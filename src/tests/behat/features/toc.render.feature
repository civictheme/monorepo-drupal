@p0 @civictheme @civictheme_toc
Feature: Table Of Contents render

  @javascript
  Scenario: Render TOC for the relevant data on the page if it is enabled or do not render it at all.
    Given the following "civictheme_page" content exists:
      | title                | status | field_c_n_show_toc | moderation_state |
      | [TEST] Page - toc    | 1      | 1                  | published        |
      | [TEST] Page - no toc | 1      | 0                  | published        |
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page - toc" in the field "title":
      | field_c_p_content:value  | <h2>Test heading 1</h2><p>Test content 1</p><h2>Test heading 2</h2><p>Test content 2</p> <h3>Test heading 3</h3><p>Test content 3</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                  |
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page - no toc" in the field "title":
      | field_c_p_content:value  | <h2>Test heading 1</h2><p>Test content 1</p><h2>Test heading 2</h2><p>Test content 2</p> <h3>Test heading 3</h3><p>Test content 3</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page - toc"
    And I wait for 5 seconds
    Then I should see a "[data-table-of-contents-title]" element
    And the element ".ct-table-of-contents__title" should be displayed
    And I should see "On this page"
    And I should see "Test heading 1" in the ".ct-table-of-contents__links" element
    And I should see "Test heading 2" in the ".ct-table-of-contents__links" element
    And I should not see "Test heading 3" in the ".ct-table-of-contents__links" element

    When I visit the "civictheme_page" content page with the title "[TEST] Page - no toc"
    Then I should not see a ".table-of-contents-container" element
    And the element ".ct-table-of-contents__title" should not be displayed
