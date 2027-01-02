@p1 @civictheme @civictheme_attachment
Feature: Attachment render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | test_svg.svg   | public://civictheme_test/test_svg.svg   | test_svg.svg   |
      | test_pdf.pdf   | public://civictheme_test/test_pdf.pdf   | test_pdf.pdf   |

    And the following "civictheme_document" media exist:
      | name                  | field_c_m_document | moderation_state |
      | [TEST] CivicTheme PDF | public://civictheme_test/test_pdf.pdf | published        |

    And the following "civictheme_page" content exists:
      | title                       | status | moderation_state |
      | [TEST] Page attachment test | 1      | published        |

  Scenario: Attachment light without background
    Given I am an anonymous user
    And the following fields for the "civictheme_attachment" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page attachment test" in the field "title":
      | field_c_p_title          | [TEST] attachment     |
      | field_c_p_content:value  | Content text          |
      | field_c_p_content:format | civictheme_rich_text  |
      | field_c_p_theme          | light                 |
      | field_c_p_background     | 0                     |
      | field_c_p_attachments    | [TEST] CivicTheme PDF |

    When I visit the "civictheme_page" content page with the title "[TEST] Page attachment test"
    And I should see an ".ct-attachment" element
    And I should not see an ".ct-attachment.ct-attachment--with-background" element
    And I should see an ".ct-attachment.ct-theme-light" element
    And I should see an ".ct-attachment__title" element
    And I should see an ".ct-attachment__content" element
    And I should see "[TEST] attachment"
    And I should see "Content text"
    And I should see "(PDF"
    And I should see "[TEST] CivicTheme PDF"
    And I should not see "test_pdf.pdf"

  Scenario: Attachment dark with background
    Given I am an anonymous user
    And the following fields for the "civictheme_attachment" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page attachment test" in the field "title":
      | field_c_p_title          | [TEST] attachment     |
      | field_c_p_content:value  | Content text          |
      | field_c_p_content:format | civictheme_rich_text  |
      | field_c_p_theme          | dark                  |
      | field_c_p_background     | 1                     |
      | field_c_p_attachments    | [TEST] CivicTheme PDF |

    When I visit the "civictheme_page" content page with the title "[TEST] Page attachment test"
    And I should see an ".ct-attachment" element
    And I should see an ".ct-attachment.ct-attachment--with-background" element
    And I should see an ".ct-attachment.ct-theme-dark" element
    And I should see an ".ct-attachment__title" element
    And I should see an ".ct-attachment__content" element
    And I should see "[TEST] attachment"
    And I should see "Content text"
    And I should see "(PDF"
    And I should see "[TEST] CivicTheme PDF"
    And I should not see "test_pdf.pdf"

  Scenario: Attachment dark with background & Disabled Use name of media
    Given I am logged in as a user with the role "Site Administrator"
    When I visit current theme settings page
    And I uncheck "edit-components-attachment-use-media-name"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."
    Given I am an anonymous user
    And the following fields for the "civictheme_attachment" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page attachment test" in the field "title":
      | field_c_p_title          | [TEST] attachment     |
      | field_c_p_content:value  | Content text          |
      | field_c_p_content:format | civictheme_rich_text  |
      | field_c_p_theme          | dark                  |
      | field_c_p_background     | 1                     |
      | field_c_p_attachments    | [TEST] CivicTheme PDF |

    When I visit the "civictheme_page" content page with the title "[TEST] Page attachment test"
    And I should see an ".ct-attachment" element
    And I should see an ".ct-attachment.ct-attachment--with-background" element
    And I should see an ".ct-attachment.ct-theme-dark" element
    And I should see an ".ct-attachment__title" element
    And I should see an ".ct-attachment__content" element
    And I should see "[TEST] attachment"
    And I should see "Content text"
    And I should see "(PDF"
    And I should not see "[TEST] CivicTheme PDF"
    And I should see "test_pdf.pdf"

    # Reset settings.
    Given I am logged in as a user with the role "Site Administrator"
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  @security
  Scenario:XSS - Attachment
    Given I am an anonymous user
    And the following fields for the "civictheme_attachment" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page attachment test" in the field "title":
      | field_c_p_title          | <script id="test-attachment--field_c_p_title">alert('[TEST] Attachment field_c_p_title')</script>     |
      | field_c_p_content:value  | <script id="test-attachment--field_c_p_content">alert('[TEST] Attachment field_c_p_content')</script>          |
      | field_c_p_content:format | civictheme_rich_text  |
      | field_c_p_theme          | light                 |
      | field_c_p_background     | 0                     |
      | field_c_p_attachments    | [TEST] CivicTheme PDF |

    When I visit the "civictheme_page" content page with the title "[TEST] Page attachment test"
    And I should see an ".ct-attachment" element
    And I should see an ".ct-attachment__title" element
    And I should not see an "script#test-attachment--field_c_p_title" element
    And I should see "alert('[TEST] Attachment field_c_p_title')"
    And I should see an ".ct-attachment__content" element
    And I should not see an "script#test-attachment--field_c_p_content" element
    And I should see "alert('[TEST] Attachment field_c_p_content')"
