@p1 @civictheme @civictheme_accordion
Feature: Accordion render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | test_svg.svg   | public://civictheme_test/test_svg.svg   | test_svg.svg   |
      | test_pdf.pdf   | public://civictheme_test/test_pdf.pdf   | test_pdf.pdf   |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                      | status | moderation_state |
      | [TEST] Page accordion test | 1      | published        |

  Scenario: Accordion light without background
    Given I am an anonymous user
    And the following fields for the "civictheme_accordion" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page accordion test" in the field "title":
      | field_c_p_theme      | light |
      | field_c_p_background | 0     |
      | field_c_p_expand     | 0     |
    And "field_c_p_panels" in "civictheme_accordion" "paragraph" parent "field_c_n_components" in "civictheme_page" "node" with "title" of "[TEST] Page accordion test" delta "0" has "civictheme_accordion_panel" paragraph:
      | field_c_p_title          | [TEST] Accordion panel 1                                                                                                                            |
      | field_c_p_expand         | 0                                                                                                                                                   |
      | field_c_p_content:value  | <h2>[TEST] content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                |
    And "field_c_p_panels" in "civictheme_accordion" "paragraph" parent "field_c_n_components" in "civictheme_page" "node" with "title" of "[TEST] Page accordion test" delta "0" has "civictheme_accordion_panel" paragraph:
      | field_c_p_title          | [TEST] Accordion panel 2                                                                                                                            |
      | field_c_p_expand         | 0                                                                                                                                                   |
      | field_c_p_content:value  | <h2>[TEST] content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                |

    When I visit the "civictheme_page" content page with the title "[TEST] Page accordion test"
    And I should see an ".ct-accordion" element
    And I should not see an ".ct-accordion.ct-accordion--with-background" element
    And I should see an ".ct-accordion.ct-theme-light" element
    And I should see an "[data-collapsible-panel]" element
    And I should see an ".ct-accordion__content" element
    And I should see an ".ct-accordion__panels" element
    And I should see "[TEST] Accordion panel 1"
    And I should see "[TEST] Accordion panel 2"
    And I should not see an "[data-collapsible-trigger][aria-expanded='true']" element

  Scenario: Accordion dark with background
    Given I am an anonymous user
    And the following fields for the "civictheme_accordion" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page accordion test" in the field "title":
      | field_c_p_theme      | dark |
      | field_c_p_background | 1    |
      | field_c_p_expand     | 1    |
    And "field_c_p_panels" in "civictheme_accordion" "paragraph" parent "field_c_n_components" in "civictheme_page" "node" with "title" of "[TEST] Page accordion test" delta "0" has "civictheme_accordion_panel" paragraph:
      | field_c_p_title          | [TEST] Accordion panel 1                                                                                                                            |
      | field_c_p_expand         | 0                                                                                                                                                   |
      | field_c_p_content:value  | <h2>[TEST] content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                |
    And "field_c_p_panels" in "civictheme_accordion" "paragraph" parent "field_c_n_components" in "civictheme_page" "node" with "title" of "[TEST] Page accordion test" delta "0" has "civictheme_accordion_panel" paragraph:
      | field_c_p_title          | [TEST] Accordion panel 2                                                                                                                            |
      | field_c_p_expand         | 0                                                                                                                                                   |
      | field_c_p_content:value  | <h2>[TEST] content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                |

    When I visit the "civictheme_page" content page with the title "[TEST] Page accordion test"
    And I should see an ".ct-accordion" element
    And I should see an ".ct-accordion.ct-accordion--with-background" element
    And I should not see an ".ct-accordion.ct-theme-light" element
    And I should see an ".ct-accordion.ct-theme-dark" element
    And I should see an "[data-collapsible-panel]" element
    And I should see an ".ct-accordion__content" element
    And I should see an ".ct-accordion__panels" element
    And I should see "[TEST] Accordion panel 1"
    And I should see "[TEST] Accordion panel 2"
    And I wait for 2 second
    And I should see an "[data-collapsible-trigger][aria-expanded='true']" element
    And I should see an "[data-collapsible-panel][aria-hidden='false']" element


  @security
  Scenario: XSS - Accordion
    Given I am an anonymous user
    And the following fields for the "civictheme_accordion" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page accordion test" in the field "title":
      | field_c_p_theme      | dark |
      | field_c_p_background | 1    |
      | field_c_p_expand     | 1    |
    And "field_c_p_panels" in "civictheme_accordion" "paragraph" parent "field_c_n_components" in "civictheme_page" "node" with "title" of "[TEST] Page accordion test" delta "0" has "civictheme_accordion_panel" paragraph:
      | field_c_p_title          | <script id="test-accordion-panel--field_c_p_title">alert('[TEST] Accordion panel 1 field_c_p_title')</script>                                                                                                                            |
      | field_c_p_expand         | 0                                                                                                                                                   |
      | field_c_p_content:value  | <script id="test-accordion-panel--field_c_p_content">alert('[TEST] Accordion panel 1 field_c_p_content')</script> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                |

    When I visit the "civictheme_page" content page with the title "[TEST] Page accordion test"
    And I should see an ".ct-accordion" element
    And I should see an ".ct-accordion.ct-accordion--with-background" element
    And I should not see an ".ct-accordion.ct-theme-light" element
    And I should see an ".ct-accordion.ct-theme-dark" element
    And I should not see an "script#test-accordion-panel--field_c_p_title" element
    And I should see "alert('[TEST] Accordion panel 1 field_c_p_title')"
    And I should not see an "script#test-accordion-panel--field_c_p_content" element
    And I should not see an "script#test-accordion-panel--field_c_p_content" element
    And I should see "alert('[TEST] Accordion panel 1 field_c_p_content')"
