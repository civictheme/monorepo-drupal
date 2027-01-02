@p1 @civictheme @civictheme_card @civictheme_navigation_card
Feature: Navigation card render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | test_svg.svg   | public://civictheme_test/test_svg.svg   | test_svg.svg   |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                             | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Navigation cards test | 1      |                        | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Navigation cards
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Navigation cards test" in the field "title":
      | field_c_p_title             | [TEST] Navigation manual list                         |
      | field_c_p_list_column_count | 4                                                     |
      | field_c_p_list_link_above   | title: "View all navigation cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                     |
    And the following fields for the "civictheme_navigation_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Navigation manual list" in the field "field_c_p_title":
      | field_c_p_image   | [TEST] CivicTheme Image               |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_summary | Summary text                          |
      | field_c_p_theme   | light                                 |
      | field_c_p_title   | Navigation card title                 |
    And the following fields for the "civictheme_navigation_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Navigation manual list" in the field "field_c_p_title":
      | field_c_p_image   | [TEST] CivicTheme Image               |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_summary | Summary text 2                        |
      | field_c_p_theme   | dark                                  |
      | field_c_p_title   | Navigation card title 1               |
    And the following fields for the "civictheme_navigation_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Navigation manual list" in the field "field_c_p_title":
      | field_c_p_image   | [TEST] CivicTheme Image               |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_summary | Summary text 3                        |
      | field_c_p_theme   | dark                                  |
      | field_c_p_title   | Navigation card title 2               |
    And the following fields for the "civictheme_navigation_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Navigation manual list" in the field "field_c_p_title":
      | field_c_p_image   | [TEST] CivicTheme Image               |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_summary | Summary text 3                        |
      | field_c_p_theme   | dark                                  |
      | field_c_p_title   | Navigation card title 3               |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Navigation cards test"
    And I should see "[TEST] Navigation manual list"
    Then the link "View all navigation cards" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see 4 ".ct-navigation-card" elements
    And I should see 4 ".ct-navigation-card__title" elements
    And I should see 4 ".ct-navigation-card__summary" elements
    And I should see "Navigation card title"
    And I should see "Navigation card title 1"
    And I should see "Navigation card title 2"
    And I should see "Navigation card title 3"
    And the element ".ct-navigation-card__image img.ct-image" with the attribute "src" and a value containing "/sites/default/files/styles/civictheme_navigation_card/public/" should exist

  @security
  Scenario:XSS - Navigation Card
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                             | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Navigation cards test | 1      |                        | published        |

    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Navigation cards test" in the field "title":
      | field_c_p_title             | [TEST] Navigation manual list                         |
      | field_c_p_list_column_count | 4                                                     |
      | field_c_p_list_link_above   | title: "View all navigation cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                     |
    And the following fields for the "civictheme_navigation_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Navigation manual list" in the field "field_c_p_title":
      | field_c_p_image   | [TEST] CivicTheme Image               |
      | field_c_p_link    | title: "Test link", uri: "https://example.com" |
      | field_c_p_summary | <script id="test-navigation-card--field_c_p_summary">alert('[TEST] Navigation card field_c_p_summary')</script>                          |
      | field_c_p_theme   | light                                 |
      | field_c_p_title   | <script id="test-navigation-card--field_c_p_title">alert('[TEST] Navigation card field_c_p_title')</script>                 |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Navigation cards test"
    And I should see an ".ct-navigation-card" element
    And I should not see an "script#test-navigation-card--field_c_p_title" element
    And I should see "alert('[TEST] Navigation card field_c_p_title')"
    And I should not see an "script#test-navigation-card--field_c_p_summary" element
    And I should see "alert('[TEST] Navigation card field_c_p_summary')"
