@p0 @civictheme @civictheme_iframe
Feature: IFrame render

  Background:
    Given the following "civictheme_page" content exists:
      | title                    | status | moderation_state |
      | [TEST] Page iframe test  | 1      | published        |
      | [TEST] Page iframe test2 | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with iframe light without background
    Given I am an anonymous user
    And the following fields for the "civictheme_iframe" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page iframe test" in the field "title":
      | field_c_p_theme            | light             |
      | field_c_p_vertical_spacing | both              |
      | field_c_p_height           | 600               |
      | field_c_p_width            | 400               |
      | field_c_p_background       | 0                 |
      | field_c_p_url              | http://app |

    When I visit the "civictheme_page" content page with the title "[TEST] Page iframe test"
    And I should see an "iframe.ct-iframe" element
    And I should see an "iframe.ct-iframe.ct-theme-light" element
    And I should see an "iframe.ct-iframe.ct-vertical-spacing-inset--both" element
    And I should see an "iframe[height=600]" element
    And I should see an "iframe[width=400]" element
    And I should see an "iframe[src^=http]" element

  Scenario: CivicTheme page content type page can be viewed by anonymous with iframe dark with background
    Given I am an anonymous user
    And the following fields for the "civictheme_iframe" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page iframe test2" in the field "title":
      | field_c_p_theme            | dark              |
      | field_c_p_vertical_spacing | both              |
      | field_c_p_height           | 600               |
      | field_c_p_width            | 400               |
      | field_c_p_background       | 1                 |
      | field_c_p_url              | http://app |

    When I visit the "civictheme_page" content page with the title "[TEST] Page iframe test2"
    And I should see an "iframe.ct-iframe" element
    And I should see an "iframe.ct-iframe.ct-theme-dark" element
    And I should see an "iframe.ct-iframe.ct-vertical-spacing-inset--both" element
    And I should see an "iframe.ct-iframe--with-background" element
    And I should see an "iframe[height=600]" element
    And I should see an "iframe[width=400]" element
    And I should see an "iframe[src^=http]" element
