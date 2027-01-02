@p0 @civictheme @civictheme_card @civictheme_publication_card
Feature: Publication card render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | test_svg.svg   | public://civictheme_test/test_svg.svg   | test_svg.svg   |
      | test_pdf1.pdf  | public://civictheme_test/test_pdf1.pdf  | test_pdf.pdf   |
      | test_pdf2.pdf  | public://civictheme_test/test_pdf2.pdf  | test_pdf.pdf   |
      | test_pdf3.pdf  | public://civictheme_test/test_pdf3.pdf  | test_pdf.pdf   |
      | test_pdf4.pdf  | public://civictheme_test/test_pdf4.pdf  | test_pdf.pdf   |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                              | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Publication cards test | 1      |                        | published        |

    And the following "civictheme_document" media exist:
      | name              | field_c_m_document | moderation_state |
      | [TEST] Document 1 | public://civictheme_test/test_pdf1.pdf | published        |
      | [TEST] Document 2 | public://civictheme_test/test_pdf2.pdf | published        |
      | [TEST] Document 3 | public://civictheme_test/test_pdf3.pdf | published        |
      | [TEST] Document 4 | public://civictheme_test/test_pdf4.pdf | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Publication cards
    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Publication cards test" in the field "title":
      | field_c_p_title             | [TEST] Publication card manual list                    |
      | field_c_p_list_column_count | 4                                                      |
      | field_c_p_list_link_above   | title: "View all publication cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                      |
    And the following fields for the "civictheme_publication_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Publication card manual list" in the field "field_c_p_title":
      | field_c_p_title    | Publication card title 1 |
      | field_c_p_summary  | Summary text 1           |
      | field_c_p_image    | [TEST] CivicTheme Image  |
      | field_c_p_document | [TEST] Document 1        |
      | field_c_p_theme    | light                    |
    And the following fields for the "civictheme_publication_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Publication card manual list" in the field "field_c_p_title":
      | field_c_p_title    | Publication card title 2 |
      | field_c_p_summary  | Summary text 2           |
      | field_c_p_image    | [TEST] CivicTheme Image  |
      | field_c_p_document | [TEST] Document 2        |
      | field_c_p_theme    | light                    |
    And the following fields for the "civictheme_publication_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Publication card manual list" in the field "field_c_p_title":
      | field_c_p_title    | Publication card title 3 |
      | field_c_p_summary  | Summary text 3           |
      | field_c_p_image    | [TEST] CivicTheme Image  |
      | field_c_p_document | [TEST] Document 3        |
      | field_c_p_theme    | dark                     |
    And the following fields for the "civictheme_publication_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Publication card manual list" in the field "field_c_p_title":
      | field_c_p_title    | Publication card title 4 |
      | field_c_p_summary  | Summary text 4           |
      | field_c_p_image    | [TEST] CivicTheme Image  |
      | field_c_p_document | [TEST] Document 4        |
      | field_c_p_theme    | dark                     |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Publication cards test"
    Then I should see "[TEST] Publication card manual list"
    And the link "View all publication cards" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see 1 ".ct-list" elements
    And I should see 4 ".ct-publication-card" elements
    And I should see 2 ".ct-publication-card.ct-theme-light" elements
    And I should see 2 ".ct-publication-card.ct-theme-dark" elements
    And I should see 4 ".ct-publication-card__content" elements
    And I should see 4 ".ct-publication-card__title" elements
    And I should see 4 ".ct-publication-card__summary" elements
    And I should see "Publication card title 1"
    And I should see "Publication card title 2"
    And I should see "Publication card title 3"
    And I should see "Publication card title 4"
    And I should not see "test_pdf1.pdf"
    And I should not see "test_pdf2.pdf"
    And I should not see "test_pdf3.pdf"
    And I should not see "test_pdf4.pdf"
    And I should see "[TEST] Document 1"
    And I should see "[TEST] Document 2"
    And I should see "[TEST] Document 3"
    And I should see "[TEST] Document 4"

    Given I am logged in as a user with the role "Site Administrator"
    When I visit current theme settings page
    And I uncheck "edit-components-publication-card-use-media-name"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."

    When I visit the "civictheme_page" content page with the title "[TEST] Page Publication cards test"
    Then I should see "[TEST] Publication card manual list"
    And the link "View all publication cards" with the href "https://example.com" within the element '.ct-list' should exist
    And I should see "test_pdf1.pdf"
    And I should see "test_pdf2.pdf"
    And I should see "test_pdf3.pdf"
    And I should see "test_pdf4.pdf"
    And I should not see "[TEST] Document 1"
    And I should not see "[TEST] Document 2"
    And I should not see "[TEST] Document 3"
    And I should not see "[TEST] Document 4"

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  @security
  Scenario:XSS - Publication Card
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | test_pdf1.pdf  | public://civictheme_test/test_pdf1.pdf  | test_pdf.pdf   |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                              | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Publication cards test | 1      |                        | published        |

    And the following "civictheme_document" media exist:
      | name              | field_c_m_document | moderation_state |
      | [TEST] Document 1 | public://civictheme_test/test_pdf1.pdf | published        |

    Given I am an anonymous user
    And the following fields for the "civictheme_manual_list" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Publication cards test" in the field "title":
      | field_c_p_title             | [TEST] Publication card manual list                    |
      | field_c_p_list_column_count | 4                                                      |
      | field_c_p_list_link_above   | title: "View all publication cards", uri: "https://example.com" |
      | field_c_p_list_fill_width   | 0                                                      |
    And the following fields for the "civictheme_publication_card" paragraph exist in the field "field_c_p_list_items" within the "civictheme_manual_list" "paragraph" entity with the value "[TEST] Publication card manual list" in the field "field_c_p_title":
      | field_c_p_title    | <script id="test-publication-card--field_c_p_title">alert('[TEST] Publication card field_c_p_title')</script> |
      | field_c_p_summary  | <script id="test-publication-card--field_c_p_summary">alert('[TEST] Publication card field_c_p_summary')</script>           |
      | field_c_p_image    | [TEST] CivicTheme Image  |
      | field_c_p_document | [TEST] Document 1        |
      | field_c_p_theme    | light                    |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Publication cards test"
    And I should see an ".ct-publication-card" element
    And I should not see an "script#test-publication-card--field_c_p_title" element
    And I should see "alert('[TEST] Publication card field_c_p_title')"
    And I should not see an "script#test-publication-card--field_c_p_summary" element
    And I should see "alert('[TEST] Publication card field_c_p_summary')"
