@p1 @civictheme @civictheme_card @civictheme_promo_card_ref
Feature: Promo reference card render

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
      | title                      | status | field_c_n_summary | field_c_n_thumbnail | field_c_n_topics                 | moderation_state |
      | [TEST] Page with container | 1      |                   |                     |                                  | published        |
      | [TEST] Referenced Page 1   | 1      | Summary 1         | [TEST] Image 1      | [TEST] Topic 11, [TEST] Topic 12 | published        |
      | [TEST] Referenced Page 2   | 1      | Summary 2         | [TEST] Image 1      | [TEST] Topic 21, [TEST] Topic 22 | published        |

  Scenario: Anonymous user can view Promo reference card
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page with container" in the field "title":
      | field_c_p_title             | [TEST] Reference cards container |
      | field_c_p_list_column_count | 3                                |
      | field_c_p_list_fill_width   | 0                                |
    And the following fields for the "civictheme_promo_card_ref" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Reference cards container" in the field "field_c_p_title":
      | field_c_p_reference | [TEST] Referenced Page 1 |
      | field_c_p_theme     | light                    |
    And the following fields for the "civictheme_promo_card_ref" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Reference cards container" in the field "field_c_p_title":
      | field_c_p_reference | [TEST] Referenced Page 2 |
      | field_c_p_theme     | dark                     |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with container"
    And I should see "[TEST] Reference cards container"
    And I should see 1 ".ct-list" elements
    And I should see 2 ".ct-promo-card" elements
    And I should see 1 ".ct-promo-card.ct-theme-light" elements
    And I should see 1 ".ct-promo-card.ct-theme-dark" elements
    And I should see 2 ".ct-promo-card__content" elements
    And I should see 2 ".ct-promo-card__image" elements
    And I should see 2 ".ct-promo-card__title" elements
    And I should see 2 ".ct-promo-card__title-link" elements
    And I should see 2 ".ct-promo-card__summary" elements
    And I should see "[TEST] Referenced Page 1"
    And I should see "Summary 1"
    And I should see "Topic 11"
    And I should see "Topic 12"
    And I should see "[TEST] Referenced Page 2"
    And I should see "Summary 2"
    And I should see "Topic 21"
    And I should see "Topic 22"
