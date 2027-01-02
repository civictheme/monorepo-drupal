@p0 @civictheme @media @civictheme_image
Feature: CivicTheme image

  Scenario: Ensure that a Image renders correctly when added to WYSIWYG.
    Given I am an anonymous user
    And the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | uuid                                 | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | 5dfa9d25-2f42-7r41-9e89-a4548dc1df26 | published        |
    And the following "civictheme_page" content exists:
      | title                  | status | moderation_state |
      | [TEST] CivicTheme Page | 1      | published        |
    And the following fields for the "civictheme_accordion" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] CivicTheme Page" in the field "title":
      | field_c_p_theme      | light |
      | field_c_p_background | 1     |
      | field_c_p_expand     | 1     |
    And "field_c_p_panels" in "civictheme_accordion" "paragraph" parent "field_c_n_components" in "civictheme_page" "node" with "title" of "[TEST] CivicTheme Page" delta "0" has "civictheme_accordion_panel" paragraph:
      | field_c_p_title          | [TEST] Accordion panel 1                                                                                                                                    |
      | field_c_p_expand         | 1                                                                                                                                                           |
      | field_c_p_content:value  | <h2>Test Image</h2><br /><drupal-media data-align="center" data-entity-type="media" data-entity-uuid="5dfa9d25-2f42-7r41-9e89-a4548dc1df26"></drupal-media> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                        |
    When I visit the "civictheme_page" content page with the title "[TEST] CivicTheme Page"
    And I should see "[TEST] CivicTheme Page"
    And should see an ".ct-accordion__content .ct-figure img" element
