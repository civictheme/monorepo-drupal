@p1 @civictheme @civictheme_card @civictheme_event_card
Feature: Event Card render

  Scenario: CivicTheme page content type page can be viewed by anonymous with event cards
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                          | status | moderation_state |
      | [TEST] Page - Event cards test | 1      | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |
      | [TEST] Topic 3 |

    And I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page - Event cards test" in the field "title":
      | field_c_p_title             | [TEST] Event manual list                    |
      | field_c_p_list_column_count | 4                                           |
      | field_c_p_list_link_above   | title: "View all events", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                           |
    And the following fields for the "civictheme_event_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Event manual list" in the field "field_c_p_title":
      | field_c_p_title                | Event card title 1                    |
      | field_c_p_summary              | Summary text 1                        |
      | field_c_p_date_range:value     | 2021-04-29                            |
      | field_c_p_date_range:end_value | 2025-05-29                            |
      | field_c_p_image                | [TEST] CivicTheme Image               |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme                | light                                 |
      | field_c_p_topics               | [TEST] Topic 1                        |
      | field_c_p_location             | [TEST] Location 1                     |
    And the following fields for the "civictheme_event_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Event manual list" in the field "field_c_p_title":
      | field_c_p_title                | Event card title 2                          |
      | field_c_p_summary              | Summary text 2                              |
      | field_c_p_date_range:value     | 2021-04-30                                  |
      | field_c_p_date_range:end_value | 2026-05-30                                  |
      | field_c_p_image                | [TEST] CivicTheme Image                     |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com/card1" |
      | field_c_p_theme                | dark                                        |
      | field_c_p_topics               | [TEST] Topic 2                              |
      | field_c_p_location             | [TEST] Location 2                           |
    And the following fields for the "civictheme_event_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Event manual list" in the field "field_c_p_title":
      | field_c_p_title                | Event card title 3                          |
      | field_c_p_summary              | Summary text 3                              |
      | field_c_p_date_range:value     | 2022-05-29                                  |
      | field_c_p_date_range:end_value | 2023-05-29                                  |
      | field_c_p_image                | [TEST] CivicTheme Image                     |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com/card2" |
      | field_c_p_theme                | light                                       |
      | field_c_p_topics               | [TEST] Topic 1                              |
      | field_c_p_location             | [TEST] Location 3                           |
    And the following fields for the "civictheme_event_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Event manual list" in the field "field_c_p_title":
      | field_c_p_title                | Event card title 4                          |
      | field_c_p_summary              | Summary text 4                              |
      | field_c_p_date_range:value     | 2023-06-29                                  |
      | field_c_p_date_range:end_value | 2027-06-29                                  |
      | field_c_p_image                | [TEST] CivicTheme Image                     |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com/card3" |
      | field_c_p_theme                | dark                                        |
      | field_c_p_location             | [TEST] Location 4                           |

    When I visit the "civictheme_page" content page with the title "[TEST] Page - Event cards test"
    And I should see "[TEST] Event manual list"
    Then the link "View all events" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see an ".ct-event-card" element
    And I should see 1 ".ct-list" elements
    And I should see 4 ".ct-event-card" elements
    And I should see 2 ".ct-event-card.ct-theme-light" elements
    And I should see 2 ".ct-event-card.ct-theme-dark" elements
    And I should see 4 ".ct-event-card__content" elements
    And I should see 4 ".ct-event-card__title" elements
    And I should see 4 ".ct-event-card__summary" elements
    And I should see 4 ".ct-event-card__location" elements
    And I should see 4 ".ct-event-card__date" elements
    And I should see 3 ".ct-event-card__tags .ct-tag" elements
    And I should see "Event card title 1"
    And I should see "Event card title 2"
    And I should see "Event card title 3"
    And I should see "Event card title"
    And I should see "[TEST] Topic 1"
    And I should see "[TEST] Topic 2"
    And I should see "[TEST] Location 1"
    And I should see "[TEST] Location 2"
    And I should not see "[TEST] Topic 3"
    And I should see "29 Apr 2021"
    And I should see "29 May 2022"
    And I should see "29 Jun 2023"
    And the element ".ct-event-card__image img.ct-image" with the attribute "src" and a value containing "/sites/default/files/styles/civictheme_event_card/public/" should exist

  @security
  Scenario:XSS - Event Card
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                          | status | moderation_state |
      | [TEST] Page - Event cards test | 1      | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |

    And I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page - Event cards test" in the field "title":
      | field_c_p_title             | [TEST] Event manual list                    |
      | field_c_p_list_column_count | 4                                           |
      | field_c_p_list_link_above   | title: "View all events", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                           |
    And the following fields for the "civictheme_event_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Event manual list" in the field "field_c_p_title":
      | field_c_p_title                | <script id="test-event-card--field_c_p_title">alert('[TEST] Event card field_c_p_title')</script>                    |
      | field_c_p_summary              | <script id="test-event-card--field_c_p_summary">alert('[TEST] Event card field_c_p_summary')</script>                        |
      | field_c_p_date_range:value     | 2021-04-29                            |
      | field_c_p_date_range:end_value | 2025-05-29                            |
      | field_c_p_image                | [TEST] CivicTheme Image               |
      | field_c_p_link                 | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme                | light                                 |
      | field_c_p_topics               | [TEST] Topic 1                        |
      | field_c_p_location             | <script id="test-event-card--field_c_p_location">alert('[TEST] Event card field_c_p_location')</script>                     |

    When I visit the "civictheme_page" content page with the title "[TEST] Page - Event cards test"
    And I should see an ".ct-event-card" element
    And I should not see an "script#test-event-card--field_c_p_title" element
    And I should see "alert('[TEST] Event card field_c_p_title')"
    And I should not see an "script#test-event-card--field_c_p_summary" element
    And I should see "alert('[TEST] Event card field_c_p_summary')"
    And I should not see an "script#test-event-card--field_c_p_location" element
    And I should see "alert('[TEST] Event card field_c_p_location')"
