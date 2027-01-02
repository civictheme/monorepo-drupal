@p1 @civictheme @civictheme_pagination @skipped
# Skipped until exposed filters are fixed.
Feature: Pagination

  Background:
    Given the following "civictheme_page" content exists:
      | title          | status | moderation_state |
      | [TEST] Page 1  | 1      | published        |
      | [TEST] Page 2  | 1      | published        |
      | [TEST] Page 3  | 1      | published        |
      | [TEST] Page 4  | 1      | published        |
      | [TEST] Page 5  | 1      | published        |
      | [TEST] Page 6  | 1      | published        |
      | [TEST] Page 7  | 1      | published        |
      | [TEST] Page 8  | 1      | published        |
      | [TEST] Page 9  | 1      | published        |
      | [TEST] Page 10 | 1      | published        |
      | [TEST] Page 11 | 1      | published        |
      | [TEST] Page 12 | 1      | published        |
      | [TEST] Page 13 | 1      | published        |
      | [TEST] Page 14 | 1      | published        |
      | [TEST] Page 15 | 1      | published        |
      | [TEST] Page 16 | 1      | published        |
      | [TEST] Page 17 | 1      | published        |
      | [TEST] Page 18 | 1      | published        |
      | [TEST] Page 19 | 1      | published        |
      | [TEST] Page 20 | 1      | published        |
      | [TEST] Page 21 | 1      | published        |
      | [TEST] Page 22 | 1      | published        |
      | [TEST] Page 23 | 1      | published        |
      | [TEST] Page 24 | 1      | published        |
      | [TEST] Page 25 | 1      | published        |

  @testmode
  Scenario: Views page with full pager and items per page should render and function correctly
    Given I am an anonymous user
    When I visit "civictheme-no-sidebar/test-table"
    Then I should see "Civictheme test table"
    Then I should see an ".ct-list table.ct-table" element
    And I should see 5 ".ct-list table.ct-table tbody tr" elements
    # Ensure full pager is rendered correctly and links are working as expected.
    And I should see an ".ct-list__results-below .ct-pagination" element
    And I should not see "First" in the ".ct-list__results-below .ct-pagination" element
    And I should see "Prev" in the ".ct-list__results-below .ct-pagination .ct-pagination__link[disabled]" element
    And I should see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should not see a ".ct-pagination .ct-pagination__item--ellipsis-next" element
    And I should not see a ".ct-pagination .ct-pagination__item--ellipsis-previous" element
    And I follow "2"
    And I should see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should see "First" in the ".ct-list__results-below .ct-pagination" element
    And I follow "Last"
    And I should not see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should see "First" in the ".ct-list__results-below .ct-pagination" element
    And I should see "Next" in the ".ct-list__results-below .ct-pagination .ct-pagination__link[disabled]" element
    And I should see "Items per page" in the ".ct-list__results-below .ct-pagination .ct-pagination__items_per_page" element
    And I should not see a ".ct-pagination .ct-pagination__item--ellipsis-next" element
    And I should not see a ".ct-pagination .ct-pagination__item--ellipsis-previous" element
    And the option "5" within the select "items_per_page" should exist
    And the option "10" within the select "items_per_page" should exist
    And the option "25" within the select "items_per_page" should exist
    And the option "50" within the select "items_per_page" should exist
    And the option "5" within the select "items_per_page" should be selected
    And I select "25" from "items_per_page"
    And I press "Apply"
    And I should see an ".ct-list table.ct-table" element
    And I should see 25 ".ct-list table.ct-table tbody tr" elements
    And the option "25" within the select "items_per_page" should be selected

  @testmode
  Scenario: Views page with mini pager and items per page should render and function correctly
    Given I am an anonymous user
    When I visit "civictheme-no-sidebar/test-table-mini-pager"
    Then I should see "Civictheme test table"
    Then I should see an ".ct-list table.ct-table" element
    And I should see 5 ".ct-list table.ct-table tbody tr" elements
    And I should see an ".ct-list__results-below .ct-pagination" element
    And I should not see "First" in the ".ct-list__results-below .ct-pagination" element
    And I should see "Prev" in the ".ct-list__results-below .ct-pagination .ct-pagination__link[disabled]" element
    And I should see "1" in the ".ct-list__results-below .ct-pagination .ct-pagination__link.ct-link--active" element
    And I should not see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should see a ".ct-pagination .ct-pagination__item--ellipsis-next" element
    And I should not see a ".ct-pagination .ct-pagination__item--ellipsis-previous" element
    And I follow "Next"
    And I should see a ".ct-pagination .ct-pagination__item--ellipsis-next" element
    And I should see a ".ct-pagination .ct-pagination__item--ellipsis-previous" element
    And I should not see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should not see "First" in the ".ct-list__results-below .ct-pagination" element
    And I should see "2" in the ".ct-list__results-below .ct-pagination .ct-pagination__link.ct-link--active" element
    And I follow "Prev"
    And I should see "Prev" in the ".ct-list__results-below .ct-pagination .ct-pagination__link[disabled]" element
    And I should see "1" in the ".ct-list__results-below .ct-pagination .ct-pagination__link.ct-link--active" element
    And I should see "Items per page" in the ".ct-list__results-below .ct-pagination .ct-pagination__items_per_page" element
    And the option "5" within the select "items_per_page" should exist
    And the option "10" within the select "items_per_page" should exist
    And the option "25" within the select "items_per_page" should exist
    And the option "50" within the select "items_per_page" should exist
    And the option "5" within the select "items_per_page" should be selected
    And I select "25" from "items_per_page"
    And I press "Apply"
    And I should see an ".ct-list table.ct-table" element
    And I should see 25 ".ct-list table.ct-table tbody tr" elements
    And the option "25" within the select "items_per_page" should be selected
