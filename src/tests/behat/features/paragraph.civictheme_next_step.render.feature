@p0 @civictheme @civictheme_next_step
Feature: Next step render

  Background:
    Given the following "civictheme_page" content exists:
      | title                        | status | moderation_state |
      | [TEST] Page Next step test   | 1      | published        |
      | [TEST] Page Next step test 1 | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Next step light with vertical spacing
    Given I am an anonymous user
    And the following fields for the "civictheme_next_step" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Next step test" in the field "title":
      | field_c_p_title            | [TEST] Next step title                          |
      | field_c_p_theme            | light                                           |
      | field_c_p_content:value    | [TEST] Content text                             |
      | field_c_p_content:format   | civictheme_rich_text                            |
      | field_c_p_vertical_spacing | both                                            |
      | field_c_p_link             | title: "[TEST] link 1", uri: "https://example.com/link1" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Next step test"
    And I should see an ".ct-next-step" element
    And I should see an ".ct-next-step.ct-theme-light" element
    And I should not see an ".ct-next-step.ct-theme-dark" element
    And I should see an ".ct-next-step.ct-vertical-spacing-inset--both" element
    And I should see "[TEST] Next step title"
    And I should see "[TEST] Content text"
    And I should see an ".ct-next-step__title" element
    And I should see an ".ct-next-step__content" element
    And the response should contain "https://example.com/link1"

  Scenario: CivicTheme page content type page can be viewed by anonymous with next step dark without vertical space
    Given I am an anonymous user
    And the following fields for the "civictheme_next_step" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Next step test 1" in the field "title":
      | field_c_p_title            | [TEST] Next step title                          |
      | field_c_p_theme            | dark                                            |
      | field_c_p_content:value    | [TEST] Content text                             |
      | field_c_p_content:format   | civictheme_rich_text                            |
      | field_c_p_vertical_spacing | 0                                               |
      | field_c_p_link             | title: "[TEST] link 2", uri: "https://example.com/link2" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Next step test 1"
    And I should see an ".ct-next-step" element
    And I should not see an ".ct-next-step.ct-theme-light" element
    And I should see an ".ct-next-step.ct-theme-dark" element
    And I should not see an ".ct-next-step.ct-vertical-spacing-inset--both" element
    And I should see "[TEST] Next step title"
    And I should see "[TEST] Content text"
    And I should see an ".ct-next-step__title" element
    And I should see an ".ct-next-step__content" element
    And the response should contain "https://example.com/link2"

  @security
  Scenario:XSS - Next step
    Given I am an anonymous user
    And the following fields for the "civictheme_next_step" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Next step test" in the field "title":
      | field_c_p_title            | <script id="test-next-step--field_c_p_title">alert('[TEST] Next step field_c_p_title')</script>                          |
      | field_c_p_theme            | light                                           |
      | field_c_p_content:value    | <script id="test-next-step--field_c_p_content">alert('[TEST] Next step field_c_p_content')</script>                             |
      | field_c_p_content:format   | civictheme_rich_text                            |
      | field_c_p_vertical_spacing | both                                            |
      | field_c_p_link             | title: "[TEST] link 1", uri: "https://example.com/link1" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Next step test"
    And I should see an ".ct-next-step" element
    And I should see an ".ct-next-step.ct-theme-light" element
    And I should see an ".ct-next-step__title" element
    And I should not see an "script#test-next-step--field_c_p_title" element
    And I should see "alert('[TEST] Next step field_c_p_title')"
    And I should see an ".ct-next-step__content" element
    And I should not see an "script#test-next-step--field_c_p_content" element
    And I should see "alert('[TEST] Next step field_c_p_content')"
