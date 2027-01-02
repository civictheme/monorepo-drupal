@p1 @civictheme @civictheme_automated_list
Feature: Automated list render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name           | field_c_m_image | moderation_state | status |
      | [TEST] Image 1 | public://civictheme_test/test_image.jpg | published        | 1      |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |
      | [TEST] Topic 3 |
      | [TEST] Topic 4 |

    And the following "civictheme_page" content exists:
      | title                                 | created                | status | field_c_n_topics                               | moderation_state |
      | Test page with Automated list content |                        | 1      |                                                | published        |
      | [TEST] Page 1                         | [relative:-1 minutes]  | 1      | [TEST] Topic 1, [TEST] Topic 2, [TEST] Topic 3 | published        |
      | [TEST] Page 2                         | [relative:-2 minutes]  | 1      | [TEST] Topic 1, [TEST] Topic 2, [TEST] Topic 3 | published        |
      | [TEST] Page 3                         | [relative:-3 minutes]  | 1      | [TEST] Topic 1                                 | published        |
      | [TEST] Page 4                         | [relative:-4 minutes]  | 1      | [TEST] Topic 1                                 | published        |
      | [TEST] Page 5                         | [relative:-5 minutes]  | 1      | [TEST] Topic 2                                 | published        |
      | [TEST] Page 6                         | [relative:-6 minutes]  | 1      | [TEST] Topic 2                                 | published        |
      | [TEST] Page 7                         | [relative:-7 minutes]  | 1      | [TEST] Topic 3                                 | published        |
      | [TEST] Page 8                         | [relative:-8 minutes]  | 1      | [TEST] Topic 3                                 | published        |
      | [TEST] Page 9                         | [relative:-9 minutes]  | 1      |                                                | published        |
      | [TEST] Page 10                        | [relative:-10 minutes] | 1      |                                                | published        |
      | [TEST] Page 11                        | [relative:-11 minutes] | 0      |                                                | draft            |
      | [TEST] Page 12                        | [relative:-12 minutes] | 0      | [TEST] Topic 3                                 | draft            |
      | [TEST] Page 13                        | [relative:-13 minutes] | 1      |                                                | published        |
      | [TEST] Page 14                        | [relative:-14 minutes] | 1      |                                                | published        |
      | [TEST] Page 15                        | [relative:-15 minutes] | 1      |                                                | published        |

    And the following "civictheme_event" content exists:
      | title                     | created                | status | field_c_n_summary | field_c_n_thumbnail | field_c_n_topics               | field_c_n_date_range:value | field_c_n_date_range:end_value | moderation_state |
      | [TEST] Referenced Event 1 | [relative:-16 minutes] | 1      | Summary 1         | [TEST] Image 1      | [TEST] Topic 1, [TEST] Topic 2 | 2022-07-01T09:45:00        | 2022-08-14T11:30:00            | published        |
      | [TEST] Referenced Event 2 | [relative:-17 minutes] | 1      | Summary 2         | [TEST] Image 1      | [TEST] Topic 3, [TEST] Topic 4 | 2023-07-01T09:45:00        | 2023-08-14T11:30:00            | published        |
      | [TEST] Referenced Event 3 | [relative:-18 minutes] | 1      | Summary 3         | [TEST] Image 1      | [TEST] Topic 3, [TEST] Topic 4 | 2024-07-01T09:45:00        | 2025-08-14T11:30:00            | published        |

  @testmode
  Scenario: Automated list, All results (limited to a large number to fit on the page)
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title             | [TEST] Automated list title                         |
      | field_c_p_content:value     | [TEST] Automated list content <h2>subtitle</h2>     |
      | field_c_p_content:format    | civictheme_rich_text                                |
      | field_c_p_list_link_above   | title: "[TEST] Link above", uri: "https://example.com/above" |
      | field_c_p_list_link_below   | title: "[TEST] Link below", uri: "https://example.com/below" |
      | field_c_p_list_column_count | 4                                                   |
      | field_c_p_list_fill_width   | 0                                                   |
      | field_c_p_theme             | light                                               |
      | field_c_p_background        | 1                                                   |
      | field_c_p_vertical_spacing  | both                                                |
      # Limiting to a number much larger that a total number of test nodes to test without a pager.
      | field_c_p_list_limit_type   | limited                                             |
      | field_c_p_list_limit        | 96                                                  |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And I should see a ".ct-list.ct-list--with-background" element
    And I should see a ".ct-list.ct-vertical-spacing-inset--both" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"
    And I should see "[TEST] Automated list content"
    And the response should contain "[TEST] Automated list content <h2>subtitle</h2>"
    And the link "[TEST] Link above" with the href "https://example.com/above" within the element '.ct-list' should exist
    And the link "[TEST] Link below" with the href "https://example.com/below" within the element '.ct-list' should exist

    # 'Show x of y' is not visible.
    And I should not see an ".ct-list__results-count" element

    And I should see a ".ct-list__rows" element
    # 16 items = 15 pages - 2 pages unpublished + 3 events
    And I should see 16 ".ct-promo-card, .ct-event-card" elements
    And I should see 13 ".ct-promo-card.ct-theme-light" elements
    And I should see 3 ".ct-event-card.ct-theme-light" elements
    And I should not see an ".ct-list__filters" element
    # Pager is not visible since there is not enough items (less than a set limit of 96) on the page.
    And I should not see an ".ct-list__pagination" element

  @testmode
  Scenario: Automated list, unlimited with no limit
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title           | [TEST] Automated list title |
      | field_c_p_list_limit_type | unlimited                   |
      | field_c_p_list_limit      | 0                           |
    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    And I should see 12 ".ct-promo-card" elements
    And I should see 12 ".ct-promo-card.ct-theme-light" elements
    And I should not see an ".ct-list__filters" element

    # 'Show x of y' is visible.
    And I should see an ".ct-list__results-count" element

    # Pager is visible and set to a number of pages in the view.
    And I should see an ".ct-list__pagination" element
    # Items per page is visible.
    And I should see an ".ct-list__pagination .ct-pagination__items_per_page" element
    # Go to a second page and assert that the content is still present there (pager did not interfere with the pagination links).
    When I follow "2"
    Then I should see 4 ".ct-promo-card, .ct-event-card" elements

  @testmode
  Scenario: Automated list, unlimited with limit
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title           | [TEST] Automated list title |
      | field_c_p_list_limit_type | unlimited                   |
      | field_c_p_list_limit      | 6                           |
    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    And I should see 6 ".ct-promo-card" elements
    And I should see 6 ".ct-promo-card.ct-theme-light" elements
    And I should not see an ".ct-list__filters" element

    # 'Show x of y' is visible.
    And I should see an ".ct-list__results-count" element

    # Pager is visible and set to a custom number of pages.
    And I should see an ".ct-list__pagination" element
    # Items per page is not visible since it is a custom number not from the list of available 'items per page' values.
    And I should not see an ".ct-list__pagination .ct-pagination__items_per_page" element
    # Go to a second page and assert that the content is still present there (pager did not interfere with the pagination links).
    When I follow "2"
    Then I should see 6 ".ct-promo-card" elements

  @testmode
  Scenario: Automated list, limited with limit
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title           | [TEST] Automated list title |
      | field_c_p_list_limit_type | limited                     |
      | field_c_p_list_limit      | 6                           |
    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    # 'Show x of y' is not visible.
    And I should not see an ".ct-list__results-count" element

    And I should see 6 ".ct-promo-card" elements
    And I should see 6 ".ct-promo-card.ct-theme-light" elements
    And I should not see an ".ct-list__filters" element
    # Pager is not visible since there is a hard limit of 6 items was set.
    And I should not see an ".ct-list__pagination" element

  @testmode
  Scenario: Automated list, topics
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title       | [TEST] Automated list title    |
      | field_c_p_list_topics | [TEST] Topic 1, [TEST] Topic 2 |
    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    And I should see 7 ".ct-promo-card, .ct-event-card" elements
    And I should see 6 ".ct-promo-card.ct-theme-light" elements
    And I should see 1 ".ct-event-card.ct-theme-light" elements
    And I should not see an ".ct-list__pagination" element
    And I should not see an ".ct-list__filters" element

  @testmode
  Scenario: Automated list, pagination
    # Additional testing of links within pagination.
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title           | [TEST] Automated list title |
      | field_c_p_list_limit_type | unlimited                   |
      | field_c_p_list_limit      | 2                           |
    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    And I should see 2 ".ct-promo-card" elements
    And I should see 2 ".ct-promo-card.ct-theme-light" elements
    And I should see an ".ct-list__pagination" element
    # Items per page is not visible since it is a custom number not from the list of available 'items per page' values.
    And I should not see an ".ct-list__pagination .ct-pagination__items_per_page" element

    And I should not see "First" in the ".ct-list__results-below .ct-pagination" element
    And I should see "Previous" in the ".ct-list__results-below .ct-pagination .ct-pagination__link[disabled]" element
    And I should see "Last" in the ".ct-list__results-below .ct-pagination" element

    When I follow "2"
    Then I should see 2 ".ct-promo-card" elements
    And I should see 2 ".ct-promo-card.ct-theme-light" elements
    And I should see an ".ct-list__pagination" element
    # Items per page is not visible since it is a custom number not from the list of available 'items per page' values.
    And I should not see an ".ct-list__pagination .ct-pagination__items_per_page" element
    And I should see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should see "First" in the ".ct-list__results-below .ct-pagination" element

    When I follow "Last"
    And I should not see "Last" in the ".ct-list__results-below .ct-pagination" element
    And I should see "First" in the ".ct-list__results-below .ct-pagination" element
    And I should see "Next" in the ".ct-list__results-below .ct-pagination .ct-pagination__link[disabled]" element

  @testmode
  Scenario: Automated list, Event
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title             | [TEST] Automated list title |
      | field_c_p_list_content_type | civictheme_event            |
    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    And I should see 3 ".ct-event-card" elements
    And I should see 3 ".ct-event-card.ct-theme-light" elements
    And I should not see an ".ct-list__pagination" element
    And I should not see an ".ct-list__filters" element

  @testmode
  Scenario: Automated list, different view from listing type field
    Given the following "civictheme_page" content exists:
      | title          | created            | status | moderation_state | field_c_n_vertical_spacing |
      | [TEST] Page 16 | [relative:-5 days] | 1      | published        | both                       |
      | [TEST] Page 17 | [relative:-5 days] | 1      | published        | both                       |
      | [TEST] Page 18 | [relative:-5 days] | 1      | published        | top                        |
      | [TEST] Page 19 | [relative:-5 days] | 1      | published        | top                        |

    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title            | [TEST] Automated list title |
      | field_c_p_list_limit_type  | unlimited                   |
      | field_c_p_list_limit       | 6                           |
      | field_c_p_list_filters_exp | title                       |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    And I should see "[TEST] Automated list title"

    And I should see 6 ".ct-promo-card" elements
    And I should see 6 ".ct-promo-card.ct-theme-light" elements
    And I should see an ".ct-list__pagination" element
    And I should see an ".ct-list__filters" element

    # Add a Test view as a list type.
    # This view only shows items older than 2 days, having a 'top' vertical
    # spacing (to assert the adjustems via preprocess hook) and has a Title
    # filter exposed.
    When I am logged in as a user with the role "Administrator"
    And I go to "admin/structure/paragraphs_type/civictheme_automated_list/fields/paragraph.civictheme_automated_list.field_c_p_list_type"
    And I fill in the following:
      | field_storage[subform][settings][allowed_values][table][0][item][label] | Default                                      |
      | field_storage[subform][settings][allowed_values][table][0][item][key]   | civictheme_automated_list__block1            |
      | field_storage[subform][settings][allowed_values][table][1][item][label] | Test                                         |
      | field_storage[subform][settings][allowed_values][table][1][item][key]   | civictheme_automated_list_test__block_test_1 |
    And I press "Save settings"

    # Select newly added list type Test.
    And I visit the "civictheme_page" content edit page with the title "Test page with Automated list content"
    And I press "field_c_n_components_0_edit"
    And I select "Test" from "edit-field-c-n-components-0-subform-field-c-p-list-type"
    And I press "Save"

    And I should see 2 ".ct-promo-card" elements
    # Preprocess hook overrides the 'item_theme' to be 'dark'.
    And I should see 2 ".ct-promo-card.ct-theme-dark" elements
    And I should not see an ".ct-list__pagination" element

    And I should see an ".ct-list__filters" element
    And the field "Title" should exist
    And should see an "input[name='title']" element
    And should not see an "input[name='title'].required" element

  Scenario: Automated list, all filters shown
    Given the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title            | [TEST] Automated list title |
      | field_c_p_list_limit_type  | unlimited                   |
      | field_c_p_list_filters_exp | title, topic, type          |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see an ".ct-list__filters" element
    And I should see an ".ct-group-filter__filters select[name='topic[]']" element
    And I should see an ".ct-group-filter__filters select[name=type]" element
    And I should see an ".ct-group-filter__filters input[name=title]" element

  Scenario: Automated list, no filters shown
    Given the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title            | [TEST] Automated list title |
      | field_c_p_list_limit_type  | unlimited                   |
      | field_c_p_list_filters_exp |                             |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should not see an ".ct-list__filters" element
    And I should not see an ".ct-group-filter__filters select[name=topic]" element
    And I should not see an ".ct-group-filter__filters select[name=type]" element
    And I should not see an ".ct-group-filter__filters input[name=title]" element

  Scenario: Automated list, some filters shown
    Given the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title            | [TEST] Automated list title |
      | field_c_p_list_limit_type  | unlimited                   |
      | field_c_p_list_filters_exp | title, topic                |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see an ".ct-list__filters" element
    And I should see an ".ct-group-filter__filters select[name='topic[]']" element
    And I should not see an ".ct-group-filter__filters select[name=type]" element
    And I should see an ".ct-group-filter__filters input[name=title]" element

  @javascript
  Scenario: Automated list, selected filter chips render after applying topic filter
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title            | [TEST] Automated list title |
      | field_c_p_list_limit_type  | unlimited                   |
      # Two filters required so the exposed form takes the group-filter path
      # (single filter routes through single-filter, which has no selected-filter UI).
      | field_c_p_list_filters_exp | topic, type                 |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see an ".ct-group-filter__filters select[name='topic[]']" element

    # Open the Topics popover so the select inside becomes interactable.
    # Filters render in view order (type, topic) so Topics is the 2nd item.
    When I click on the element ".ct-group-filter__filters li:nth-of-type(2) .ct-popover__link"
    And I wait for AJAX to finish
    # The popover expands with a 250ms collapsible animation; interacting with
    # the select mid-animation fails as not-interactable.
    And I wait for 1 second

    # Select two topics and submit the exposed filter form.
    When I select "[TEST] Topic 1" from "topic[]"
    And I additionally select "[TEST] Topic 2" from "topic[]"
    And I press "Apply filters"
    And I wait for AJAX to finish

    # The selected-filter block now renders.
    Then I should see a ".ct-group-filter__selected-filter-controls" element
    And I should see a ".ct-chip[aria-label='Remove filter: Topics: [TEST] Topic 1']" element
    And I should see a ".ct-chip[aria-label='Remove filter: Topics: [TEST] Topic 2']" element
    And I should see "Clear all" in the ".ct-group-filter__selected-clear" element

    # Dismissing one chip removes only that filter.
    When I click on the element ".ct-chip[aria-label='Remove filter: Topics: [TEST] Topic 1']"
    Then I should not see a ".ct-chip[aria-label='Remove filter: Topics: [TEST] Topic 1']" element
    And I should see a ".ct-chip[aria-label='Remove filter: Topics: [TEST] Topic 2']" element

    # Clear all removes the entire selected-filter block.
    When I click on the element ".ct-group-filter__selected-clear .ct-button"
    Then I should not see a ".ct-group-filter__selected-filter-controls" element

  Scenario: Automated list, is not self referenced
    Given the following "civictheme_page" content exists:
      | title                                             | status | moderation_state |
      | Test page content in list                         | 1      | published        |
      | Test page with Automated list non self referenced | 1      | published        |

    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list non self referenced" in the field "title":
      | field_c_p_theme          | light                                         |
      | field_c_p_content:value  | <h2 id="scroll-here">[TEST] Page content</h2> |
      | field_c_p_content:format | civictheme_rich_text                          |
      | field_c_p_background     | 0                                             |

    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list non self referenced" in the field "title":
      | field_c_p_title           | [TEST] Automated list title |
      | field_c_p_list_limit_type | unlimited                   |
      | field_c_p_list_limit      | 0                           |

    And I am an anonymous user
    When I visit the "civictheme_page" content page with the title "Test page with Automated list non self referenced"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And the response should contain "ct-automated-list-"
    Then I save screenshot
    And the ".ct-list .ct-list__rows" element should contain "Test page content in list"
    And the ".ct-list .ct-list__rows" element should not contain "Test page with Automated list non self referenced"

  @security
  Scenario:XSS - Automated list
    Given I am an anonymous user
    And the following fields for the "civictheme_automated_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "Test page with Automated list content" in the field "title":
      | field_c_p_title             | <script id="test-automated-list--field_c_p_title">alert('[TEST] Automated list field_c_p_title')</script>                         |
      | field_c_p_content:value     | <script id="test-automated-list--field_c_p_content">alert('[TEST] Automated list field_c_p_content')</script>     |
      | field_c_p_content:format    | civictheme_rich_text                                |
      | field_c_p_list_link_above   | title: "[TEST] Link above", uri: "https://example.com/above" |
      | field_c_p_list_link_below   | title: "[TEST] Link below", uri: "https://example.com/below" |
      | field_c_p_list_column_count | 4                                                   |
      | field_c_p_list_fill_width   | 0                                                   |
      | field_c_p_theme             | light                                               |
      | field_c_p_background        | 1                                                   |
      | field_c_p_vertical_spacing  | both                                                |
      | field_c_p_list_limit_type   | limited                                             |
      | field_c_p_list_limit        | 96                                                  |

    When I visit the "civictheme_page" content page with the title "Test page with Automated list content"
    Then I should see a ".ct-list" element
    And I should see a ".ct-list.ct-theme-light" element
    And I should not see an "script#test-automated-list--field_c_p_title" element
    And I should see "alert('[TEST] Automated list field_c_p_title')"
    And I should not see an "script#test-automated-list--field_c_p_content" element
    And I should see "alert('[TEST] Automated list field_c_p_content')"
