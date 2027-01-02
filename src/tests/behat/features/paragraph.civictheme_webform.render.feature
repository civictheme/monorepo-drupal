@p0 @civictheme @civictheme_webform
Feature: Webform render

  Background:
    Given the following "civictheme_page" content exists:
      | title                    | status | moderation_state |
      | [TEST] Page Webform test | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Webform
    Given I am an anonymous user
    And the following fields for the "civictheme_webform" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Webform test" in the field "title":
      | field_c_p_webform          | contact |
      | field_c_p_theme            | light   |
      | field_c_p_vertical_spacing | both    |
      | field_c_p_background       | 0       |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Webform test"
    And I should see an ".ct-webform" element
    And I should see an ".ct-webform.ct-theme-light" element
    And I should see an ".ct-webform.ct-vertical-spacing-inset--both" element
    And I should not see an ".ct-webform.ct-theme-dark" element
    And I should see an "form.ct-webform.ct-theme-light" element
    And the field "Your Name" should exist
    And the field "Your Email" should exist
    And the field "Subject" should exist
    And the field "Message" should exist

  Scenario: Webform form tag inherits the dark theme from the paragraph
    Given I am an anonymous user
    And the following fields for the "civictheme_webform" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Webform test" in the field "title":
      | field_c_p_webform          | contact |
      | field_c_p_theme            | dark    |
      | field_c_p_vertical_spacing | both    |
      | field_c_p_background       | 0       |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Webform test"
    And I should see an "form.ct-webform.ct-theme-dark" element
    And I should not see an "form.ct-webform.ct-theme-light" element
