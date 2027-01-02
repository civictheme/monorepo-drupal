@p1 @civictheme @civictheme_message
Feature: Message render

  Background:
    Given the following "civictheme_page" content exists:
      | title                    | status | moderation_state |
      | [TEST] Page message test | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with message light
    Given I am an anonymous user
    And the following fields for the "civictheme_message" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page message test" in the field "title":
      | field_c_p_title          | [TEST] message title                                                                               |
      | field_c_p_theme          | light                                                                                              |
      | field_c_p_content:value  | Content text                                                                                       |
      | field_c_p_content:format | civictheme_rich_text                                                                               |
      | field_c_p_message_type   | information                                                                                        |
      | field_c_p_background     | 1                                                                                                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page message test"
    Then I should see an ".ct-message" element
    And I should see an ".ct-message.ct-theme-light" element
    And I should not see an ".ct-message.ct-theme-dark" element
    And I should see an ".ct-message__title" element
    And I should see an ".ct-message__content" element
    And I should see "[TEST] message title"
    And I should see "Content text"
    And save screenshot

  Scenario: CivicTheme page content type page can be viewed by anonymous with message dark
    Given I am an anonymous user
    And the following fields for the "civictheme_message" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page message test" in the field "title":
      | field_c_p_title        | [TEST] message title |
      | field_c_p_theme        | dark                 |
      | field_c_p_content:value  | Content text                                                                                       |
      | field_c_p_content:format | civictheme_rich_text                                                                               |
      | field_c_p_message_type | warning              |
      | field_c_p_background   | 0                    |

    When I visit the "civictheme_page" content page with the title "[TEST] Page message test"
    Then I should see an ".ct-message" element
    And I should see an ".ct-message.ct-theme-dark" element
    And I should not see an ".ct-message.ct-theme-light" element
    And I should see an ".ct-message__title" element
    And I should see an ".ct-message__content" element
    And I should see "[TEST] message title"
    And I should see "Content text"
    And save screenshot

  @security
  Scenario:XSS - Message
    Given I am an anonymous user
    And the following fields for the "civictheme_message" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page message test" in the field "title":
      | field_c_p_title          | <script id="test-message--field_c_p_title">alert('[TEST] Message field_c_p_title')</script>                                                                               |
      | field_c_p_theme          | light                                                                                              |
      | field_c_p_content:value  | <script id="test-message--field_c_p_content">alert('[TEST] Message field_c_p_content')</script>                                                                                       |
      | field_c_p_content:format | civictheme_rich_text                                                                               |
      | field_c_p_message_type   | information                                                                                        |
      | field_c_p_background     | 1                                                                                                  |

    When I visit the "civictheme_page" content page with the title "[TEST] Page message test"
    Then I should see an ".ct-message" element
    And I should see an ".ct-message.ct-theme-light" element
    And I should see an ".ct-message__title" element
    And I should not see an "script#test-message--field_c_p_title" element
    And I should see "alert('[TEST] Message field_c_p_title')"
    And I should see an ".ct-message__content" element
    And I should not see an "script#test-message--field_c_p_content" element
    And I should see "alert('[TEST] Message field_c_p_content')"
