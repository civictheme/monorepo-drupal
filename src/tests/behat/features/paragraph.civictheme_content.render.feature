@p1 @civictheme @civictheme_content
Feature: Content render

  Background:
    Given the following "civictheme_page" content exists:
      | title                    | status | moderation_state |
      | [TEST] Page content test | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with content light without background
    Given I am an anonymous user
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page content test" in the field "title":
      | field_c_p_theme          | light                                                                                                                                                    |
      | field_c_p_content:value  | <h2>[TEST] Page content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                     |
      | field_c_p_background     | 0                                                                                                                                                        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page content test"
    And I should see an ".ct-basic-content" element
    And I should see an ".ct-basic-content.ct-theme-light" element
    And I should not see an ".ct-basic-content.ct-basic-content--with-background" element
    And I should see "[TEST] Page content"

  Scenario: CivicTheme page content type page can be viewed by anonymous with content dark with background
    Given I am an anonymous user
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page content test" in the field "title":
      | field_c_p_theme          | dark                                                                                                                                                     |
      | field_c_p_content:value  | <h2>[TEST] Page content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                     |
      | field_c_p_background     | 1                                                                                                                                                        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page content test"
    And I should see an ".ct-basic-content" element
    And I should see an ".ct-basic-content.ct-theme-dark" element
    And I should see an ".ct-basic-content.ct-basic-content--with-background" element
    And I should not see an ".ct-basic-content.ct-theme-light" element
    And I should see "[TEST] Page content"

  @security
  Scenario:XSS - Content
    Given I am an anonymous user
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page content test" in the field "title":
      | field_c_p_theme          | light                                                                                                                                                    |
      | field_c_p_content:value  | <script id="test-content--field_c_p_content">alert('[TEST] Content field_c_p_content')</script> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                     |
      | field_c_p_background     | 0                                                                                                                                                        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page content test"
    And I should see an ".ct-basic-content" element
    And I should see an ".ct-basic-content.ct-theme-light" element
    And I should not see an "script#test-content--field_c_p_content" element
    And I should see "alert('[TEST] Content field_c_p_content')"
