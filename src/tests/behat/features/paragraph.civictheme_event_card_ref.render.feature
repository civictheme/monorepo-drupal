@p1 @civictheme @civictheme_card @civictheme_event_card_ref
Feature: Event reference card render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name           | field_c_m_image | moderation_state |
      | [TEST] Image 1 | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_topics" terms exist:
      | name            |
      | [TEST] Topic 11 |
      | [TEST] Topic 12 |
      | [TEST] Topic 21 |
      | [TEST] Topic 22 |

    And the following "civictheme_page" content exists:
      | title                      | status | moderation_state |
      | [TEST] Page with container | 1      | published        |

    And the following "civictheme_event" content exists:
      | title                     | status | field_c_n_summary | field_c_n_thumbnail | field_c_n_topics                 | field_c_n_date_range:value | field_c_n_date_range:end_value | moderation_state |
      | [TEST] Referenced Event 1 | 1      | Summary 1         | [TEST] Image 1      | [TEST] Topic 11, [TEST] Topic 12 | 2022-07-01T09:45:00        | 2022-08-14T11:30:00            | published        |
      | [TEST] Referenced Event 2 | 1      | Summary 2         | [TEST] Image 1      | [TEST] Topic 21, [TEST] Topic 22 | 2023-07-01T09:45:00        | 2023-08-14T11:30:00            | published        |

  Scenario: Anonymous user can view Event reference card
    Given I am an anonymous user

    And the following fields for the "civictheme_map" paragraph exist in the field "field_c_n_location" within the "civictheme_event" "node" entity with the value "[TEST] Referenced Event 1" in the field "title":
      | field_c_p_embed_url | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=australia&t=&z=3&ie=UTF8&iwloc=&output=embed" |
      | field_c_p_address   | Address 1                                                                                         |
    And the following fields for the "civictheme_map" paragraph exist in the field "field_c_n_location" within the "civictheme_event" "node" entity with the value "[TEST] Referenced Event 2" in the field "title":
      | field_c_p_embed_url | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=australia&t=&z=3&ie=UTF8&iwloc=&output=embed" |
      | field_c_p_address   | Address 2                                                                                         |

    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page with container" in the field "title":
      | field_c_p_title             | [TEST] Reference cards container |
      | field_c_p_list_column_count | 3                                |
      | field_c_p_list_fill_width   | 0                                |
    And the following fields for the "civictheme_event_card_ref" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Reference cards container" in the field "field_c_p_title":
      | field_c_p_reference | [TEST] Referenced Event 1 |
      | field_c_p_theme     | light                     |
    And the following fields for the "civictheme_event_card_ref" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Reference cards container" in the field "field_c_p_title":
      | field_c_p_reference | [TEST] Referenced Event 2 |
      | field_c_p_theme     | dark                      |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with container"
    And I should see "[TEST] Reference cards container"
    And I should see 1 ".ct-list" elements
    And I should see 2 ".ct-event-card" elements
    And I should see 1 ".ct-event-card.ct-theme-light" elements
    And I should see 1 ".ct-event-card.ct-theme-dark" elements
    And I should see 2 ".ct-event-card__date" elements
    And I should see 2 ".ct-event-card__content" elements
    And I should see 2 ".ct-event-card__location" elements
    And I should see 2 ".ct-event-card__image" elements
    And I should see 2 ".ct-event-card__title" elements
    And I should see 2 ".ct-event-card__title-link" elements
    And I should see 2 ".ct-event-card__summary" elements
    And I should see 2 ".ct-event-card__location" elements
    And I should see "[TEST] Referenced Event 1"
    And I should see "1 Jul 2022"
    And I should see "14 Aug 2022"
    And I should see "Address 1"
    And I should see "Summary 1"
    And I should see "Topic 11"
    And I should see "Topic 12"
    And I should see "[TEST] Referenced Event 2"
    And I should see "1 Jul 2023"
    And I should see "14 Aug 2023"
    And I should see "Address 2"
    And I should see "Summary 2"
    And I should see "Topic 21"
    And I should see "Topic 22"
