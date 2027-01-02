@p0 @civictheme @civictheme_media
Feature: CivicTheme media renders on views pages with filters

  Ensure that CivicTheme media has exposed filters as expected.

  Background:
    Given the following "civictheme_media_tags" terms exist:
      | name         |
      | [TEST] Tag 1 |
      | [TEST] Tag 2 |
    And the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
    And the following "civictheme_image" media exist:
      | name                      | field_c_m_image | field_c_m_media_tags       | moderation_state |
      | [TEST] CivicTheme Image 1 | public://civictheme_test/test_image.jpg | [TEST] Tag 1               | published        |
      | [TEST] CivicTheme Image 2 | public://civictheme_test/test_image.jpg | [TEST] Tag 1, [TEST] Tag 2 | published        |
    
  Scenario: Filter fields are present.
    Given I am logged in as a user with the role "Site Administrator"
    When I go to "admin/content/media"
    Then the response status code should be 200

    And I fill in the following:
      | field_c_m_media_tags_target_id | [TEST] Tag 1, [TEST] Tag 2 |
    And I press "Filter"

    Then I should see "[TEST] CivicTheme Image 1"
    And I should see "[TEST] CivicTheme Image 2"

    And I fill in the following:
      | field_c_m_media_tags_target_id | [TEST] Tag 2 |
    And I press "Filter"

    Then I should not see "[TEST] CivicTheme Image 1"
    And I should see "[TEST] CivicTheme Image 2"
