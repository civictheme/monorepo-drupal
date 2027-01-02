@p1 @civictheme @civictheme_card @civictheme_subject_card
Feature: Subject card render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Subject cards
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                          | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Subject cards test | 1      |                        | published        |
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Subject cards test" in the field "title":
      | field_c_p_title             | [TEST] Subject manual list                         |
      | field_c_p_list_column_count | 3                                                  |
      | field_c_p_list_link_above   | title: "View all Subject cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                  |
    And the following fields for the "civictheme_subject_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Subject manual list" in the field "field_c_p_title":
      | field_c_p_image | [TEST] CivicTheme Image               |
      | field_c_p_link  | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme | light                                 |
      | field_c_p_title | Subject card title 1                  |
    And the following fields for the "civictheme_subject_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Subject manual list" in the field "field_c_p_title":
      | field_c_p_image | [TEST] CivicTheme Image               |
      | field_c_p_link  | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme | dark                                  |
      | field_c_p_title | Subject card title 2                  |
    And the following fields for the "civictheme_subject_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Subject manual list" in the field "field_c_p_title":
      | field_c_p_link  | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme | dark                                  |
      | field_c_p_title | Subject card title 3                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Subject cards test"
    And I should see "[TEST] Subject manual list"
    Then the link "View all Subject cards" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see 1 ".ct-list" elements
    And I should see 3 ".ct-subject-card" elements
    And I should see 2 ".ct-subject-card__image img" elements
    And I should see 3 ".ct-subject-card__title" elements
    And I should not see an ".ct-navigation-card" element
    And I should see "Subject card title 1"
    And I should see "Subject card title 2"
    And I should see "Subject card title 3"

  @security
  Scenario:XSS - Subject Card
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                          | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Subject cards test | 1      |                        | published        |
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Subject cards test" in the field "title":
      | field_c_p_title             | [TEST] Subject manual list                         |
      | field_c_p_list_column_count | 3                                                  |
      | field_c_p_list_link_above   | title: "View all Subject cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                  |
    And the following fields for the "civictheme_subject_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Subject manual list" in the field "field_c_p_title":
      | field_c_p_image | [TEST] CivicTheme Image               |
      | field_c_p_link  | title: "Test link", uri: "https://example.com" |
      | field_c_p_theme | light                                 |
      | field_c_p_title | <script id="test-subject-card--field_c_p_title">alert('[TEST] Subject card field_c_p_title')</script>                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Subject cards test"
    And I should see an ".ct-subject-card" element
    And I should not see an "script#test-subject-card--field_c_p_title" element
    And I should see "alert('[TEST] Subject card field_c_p_title')"
