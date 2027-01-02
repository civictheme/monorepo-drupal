@p0 @civictheme @civictheme_table
Feature: Table render

  @testmode
  Scenario: Views page should show table with correct markup.
    Given the following "civictheme_page" content exists:
      | title         | status | created                  | moderation_state |
      | [TEST] Page 1 | 1      | [relative:1 second ago]  | published        |
      | [TEST] Page 2 | 1      | [relative:2 seconds ago] | published        |
      | [TEST] Page 3 | 1      | [relative:3 seconds ago] | published        |
      | [TEST] Page 4 | 1      | [relative:4 seconds ago] | published        |
      | [TEST] Page 5 | 1      | [relative:5 seconds ago] | published        |
      | [TEST] Page 6 | 1      | [relative:6 seconds ago] | published        |

    When I visit "civictheme-no-sidebar/table-full-pager"
    Then I should see "CivicTheme test table"
    And I should see a "table.ct-table" element
    And I should see "[TEST] Page 1"
    And I should see "[TEST] Page 2"
    And I should see "[TEST] Page 3"
    And I should see "[TEST] Page 4"
    And I should see "[TEST] Page 5"
    And I should not see "[TEST] Page 6"
    # Assert that table rows link to content.
    And I should see "[TEST] Page 1" in the ".ct-table tbody a" element
