@p1 @civictheme @media @civictheme_remote_video
Feature: CivicTheme remote video

  Background:
    Given the following "civictheme_remote_video" media do not exist:
      | name                                              |
      | [TEST] CivicTheme Remote Video Without Transcript |
      | [TEST] CivicTheme Remote Video With Transcript    |
    Given the following "civictheme_remote_video" media exist:
      | name                                              | field_c_m_oembed_video                      | field_c_m_transcript:value                | field_c_m_transcript:format | uuid                                 | moderation_state |
      | [TEST] CivicTheme Remote Video Without Transcript | https://www.youtube.com/watch?v=C0DPdy98e4c |                                           |                             | 5bca9d25-2f72-4c41-9e89-a5d48dc1cd21 | published        |
      | [TEST] CivicTheme Remote Video With Transcript    | https://www.youtube.com/watch?v=C0DPdy98e4c | [TEST] CivicTheme Remote Video Transcript | civictheme_rich_text        | 5bca9d25-2f72-4c41-9e89-a5d48dc1cd22 | published        |
    And the following "civictheme_page" content exists:
      | title                                    | status | moderation_state |
      | [TEST] CivicTheme Video and Remote Video | 1      | published        |
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] CivicTheme Video and Remote Video" in the field "title":
      | field_c_p_content:value  | <h2>Test Remote Video without transcript</h2><br /><drupal-media data-align="center" data-entity-type="media" data-entity-uuid="5bca9d25-2f72-4c41-9e89-a5d48dc1cd21"></drupal-media> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                                                  |
    And the following fields for the "civictheme_content" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] CivicTheme Video and Remote Video" in the field "title":
      | field_c_p_content:value  | <h2>Test Remote Video with transcript</h2><br /><drupal-media data-align="center" data-entity-type="media" data-entity-uuid="5bca9d25-2f72-4c41-9e89-a5d48dc1cd22"></drupal-media> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                                               |

  Scenario: Ensure that a remote video renders correctly and links correctly to transcript when added to WYSIWYG.
    Given I am an anonymous user
    When I visit the "civictheme_page" content page with the title "[TEST] CivicTheme Video and Remote Video"
    Then I should see "View transcript"
    And the element ".ct-video-player iframe" with the attribute "title" and a value containing "[TEST] CivicTheme Remote Video" should exist
    And I should see "Test Remote Video without transcript"
    And I should see "Test Remote Video with transcript"
    And I should see "View transcript"
    And I should see "[TEST] CivicTheme Remote Video Transcript"
