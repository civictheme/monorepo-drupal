@p0 @civictheme @civictheme_card @civictheme_service_card
Feature: Service card render

  Background:
    And the following "civictheme_page" content exists:
      | title                          | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Service cards test | 1      |                        | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Service cards
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Service cards test" in the field "title":
      | field_c_p_title             | [TEST] Service manual list                         |
      | field_c_p_list_column_count | 3                                                  |
      | field_c_p_list_link_above   | title: "View all Service cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                  |
    And the following fields for the "civictheme_service_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Service manual list" in the field "field_c_p_title":
      | field_c_p_title | Service card title 1                                                              |
      | field_c_p_links | title: "Test link 1", uri: "https://example.com"; title: "Test link 11", uri: "https://example.com" |
      | field_c_p_theme | light                                                                             |
    And the following fields for the "civictheme_service_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Service manual list" in the field "field_c_p_title":
      | field_c_p_title | Service card title 2                                                              |
      | field_c_p_links | title: "Test link 2", uri: "https://example.com"; title: "Test link 21", uri: "https://example.com" |
      | field_c_p_theme | dark                                                                              |
    And the following fields for the "civictheme_service_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Service manual list" in the field "field_c_p_title":
      | field_c_p_title | Service card title 3                                                                                                                                                  |
      | field_c_p_links | title: "Test link 3", uri: "https://example.com"; title: "Test link 31", uri: "https://example.com"; title: "Test link 32", uri: "https://example.com"; title: "Test link 33", uri: "https://example.com" |
      | field_c_p_theme | dark                                                                                                                                                                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Service cards test"
    And I should see "[TEST] Service manual list"
    Then the link "View all Service cards" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see 1 ".ct-list" elements
    And I should see 3 ".ct-service-card" elements
    And I should see 2 ".ct-service-card.ct-theme-dark" elements
    And I should see 1 ".ct-service-card.ct-theme-light" elements
    And I should see 3 ".ct-service-card__title" elements
    And I should see 3 ".ct-service-card__links" elements
    And I should not see an ".ct-subject-card" element
    And I should not see an ".ct-service-card img" element
    And I should see "Service card title 1"
    And I should see "Service card title 2"
    And I should see "Service card title 3"
    And I should see "Test link 1"
    And I should see "Test link 2"
    And I should see "Test link 3"

  @security
  Scenario:XSS - Service Card
    And the following "civictheme_page" content exists:
      | title                          | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Service cards test | 1      |                        | published        |

    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Service cards test" in the field "title":
      | field_c_p_title             | [TEST] Service manual list                         |
      | field_c_p_list_column_count | 3                                                  |
      | field_c_p_list_link_above   | title: "View all Service cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                  |
    And the following fields for the "civictheme_service_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Service manual list" in the field "field_c_p_title":
      | field_c_p_title | <script id="test-service-card--field_c_p_title">alert('[TEST] Service card field_c_p_title')</script>                                                              |
      | field_c_p_links | title: "<script id=\"test-service-card--field_c_p_link--0\">alert('field_c_p_link--0');</script>", uri: "https://example.com"; title: "<script id=\"test-service-card--field_c_p_link--1\">alert('field_c_p_link--1');</script>", uri: "https://example.com" |
      | field_c_p_theme | light                                                                             |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Service cards test"
    And I should see an ".ct-service-card" element
    And I should not see an "script#test-service-card--field_c_p_title" element
    And I should see "alert('[TEST] Service card field_c_p_title')"
    And I should not see an "script#test-service-card--field_c_p_link--0" element
    And I should see "field_c_p_link--0"
    And I should not see an "script#test-service-card--field_c_p_link--1" element
    And I should see "field_c_p_link--1"
