@p0 @civictheme @civictheme_card @civictheme_promo_card
Feature: Promo card render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | test_svg.svg   | public://civictheme_test/test_svg.svg   | test_svg.svg   |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                        | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Promo cards test | 1      |                        | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |
      | [TEST] Topic 3 |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Promo cards
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Promo cards test" in the field "title":
      | field_c_p_title             | [TEST] Promo manual list                         |
      | field_c_p_list_column_count | 4                                                |
      | field_c_p_list_link_above   | title: "View all promo cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                |
    And the following fields for the "civictheme_promo_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Promo manual list" in the field "field_c_p_title":
      | field_c_p_title    | Promo card title 1                    |
      | field_c_p_subtitle | Promo card subtitle 1                 |
      | field_c_p_summary  | Summary text 1                        |
      | field_c_p_image    | [TEST] CivicTheme Image               |
      | field_c_p_topics   | [TEST] Topic 1                        |
      | field_c_p_link     | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme    | light                                 |
    And the following fields for the "civictheme_promo_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Promo manual list" in the field "field_c_p_title":
      | field_c_p_title    | Promo card title 2                    |
      | field_c_p_subtitle | Promo card subtitle 2                 |
      | field_c_p_summary  | Summary text 2                        |
      | field_c_p_image    | [TEST] CivicTheme Image               |
      | field_c_p_topics   | [TEST] Topic 2                        |
      | field_c_p_link     | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme    | light                                 |
    And the following fields for the "civictheme_promo_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Promo manual list" in the field "field_c_p_title":
      | field_c_p_title    | Promo card title 3                    |
      | field_c_p_subtitle | Promo card subtitle 3                 |
      | field_c_p_summary  | Summary text 3                        |
      | field_c_p_image    | [TEST] CivicTheme Image               |
      | field_c_p_topics   | [TEST] Topic 3                        |
      | field_c_p_link     | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme    | dark                                  |
    And the following fields for the "civictheme_promo_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Promo manual list" in the field "field_c_p_title":
      | field_c_p_title    | Promo card title 4                    |
      | field_c_p_subtitle | Promo card subtitle 4                 |
      | field_c_p_summary  | Summary text 4                        |
      | field_c_p_image    | [TEST] CivicTheme Image               |
      | field_c_p_link     | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme    | dark                                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Promo cards test"
    Then I should see "[TEST] Promo manual list"
    And the link "View all promo cards" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see 1 ".ct-list" elements
    And I should see 4 ".ct-promo-card" elements
    And I should see 2 ".ct-promo-card.ct-theme-light" elements
    And I should see 2 ".ct-promo-card.ct-theme-dark" elements
    And I should see 4 ".ct-promo-card__content" elements
    And I should see 4 ".ct-promo-card__title" elements
    And I should see 4 ".ct-promo-card__summary" elements
    And I should see 3 ".ct-promo-card__tags .ct-tag" elements
    And I should see "Promo card title 1"
    And I should see "Promo card title 2"
    And I should see "Promo card title 3"
    And I should see "Promo card title 4"
    And I should see "Promo card subtitle 1"
    And I should see "Promo card subtitle 2"
    And I should see "Promo card subtitle 3"
    And I should see "Promo card subtitle 4"
    And I should see "[TEST] Topic 1"
    And I should see "[TEST] Topic 2"
    And I should see "[TEST] Topic 3"
    And the element ".ct-promo-card__image img.ct-image" with the attribute "src" and a value containing "/sites/default/files/styles/civictheme_promo_card/public/" should exist

  @security
  Scenario:XSS - Promo Card
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                        | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Promo cards test | 1      |                        | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |

    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Promo cards test" in the field "title":
      | field_c_p_title             | [TEST] Promo manual list                         |
      | field_c_p_list_column_count | 4                                                |
      | field_c_p_list_link_above   | title: "View all promo cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                |
    And the following fields for the "civictheme_promo_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Promo manual list" in the field "field_c_p_title":
      | field_c_p_title    | <script id="test-promo-card--field_c_p_title">alert('[TEST] Promo card field_c_p_title')</script>                    |
      | field_c_p_subtitle | <script id="test-promo-card--field_c_p_subtitle">alert('[TEST] Promo card field_c_p_subtitle')</script>                 |
      | field_c_p_summary  | <script id="test-promo-card--field_c_p_summary">alert('[TEST] Promo card field_c_p_summary')</script>                        |
      | field_c_p_image    | [TEST] CivicTheme Image               |
      | field_c_p_topics   | [TEST] Topic 1                        |
      | field_c_p_link     | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme    | light                                 |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Promo cards test"
    And I should see an ".ct-promo-card" element
    And I should not see an "script#test-promo-card--field_c_p_title" element
    And I should see "alert('[TEST] Promo card field_c_p_title')"
    And I should not see an "script#test-promo-card--field_c_p_subtitle" element
    And I should see "alert('[TEST] Promo card field_c_p_subtitle')"
    And I should not see an "script#test-promo-card--field_c_p_summary" element
    And I should see "alert('[TEST] Promo card field_c_p_summary')"
