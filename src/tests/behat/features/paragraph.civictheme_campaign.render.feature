@p1 @civictheme @civictheme_campaign
Feature: Campaign render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |

    And the following "civictheme_image" media exist:
      | name                    | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Image | public://civictheme_test/test_image.jpg | published        |

    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |

    And the following "civictheme_page" content exists:
      | title                       | status | moderation_state |
      | [TEST] Page Campaign test 1 | 1      | published        |
      | [TEST] Page Campaign test 2 | 1      | published        |

  Scenario: CivicTheme page content type page can be viewed by anonymous with Campaign light with vertical spacing and right image
    Given I am an anonymous user
    And the following fields for the "civictheme_campaign" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Campaign test 1" in the field "title":
      | field_c_p_title            | [TEST] Campaign title                                                                            |
      | field_c_p_theme            | light                                                                                            |
      | field_c_p_content:value    | Content text                                                                                     |
      | field_c_p_content:format   | civictheme_rich_text                                                                             |
      | field_c_p_vertical_spacing | both                                                                                             |
      | field_c_p_date             | 2021-04-29                                                                                       |
      | field_c_p_topics           | [TEST] Topic 1, [TEST] Topic 2                                                                   |
      | field_c_p_links            | title: "[TEST] link 1", uri: "https://example.com/link1"; title: "[TEST] link 2", uri: "https://example.com/link2" |
      | field_c_p_image            | [TEST] CivicTheme Image                                                                          |
      | field_c_p_image_position   | right                                                                                            |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Campaign test 1"
    And I should see an ".ct-campaign" element
    And I should see an ".ct-campaign.ct-theme-light" element
    And I should not see an ".ct-campaign.ct-theme-dark" element
    And I should see an ".ct-campaign.ct-vertical-spacing-inset--both" element
    And I should see an ".ct-campaign.ct-campaign--image-right" element
    And I should see an ".ct-campaign__content" element
    And I should see an ".ct-campaign__tags" element
    And I should see an ".ct-campaign__date" element
    And I should see an ".ct-campaign__links" element
    And I should see "[TEST] Campaign title"
    And I should see "Content text"
    And I should see "29 Apr 2021"
    And I should see "[TEST] link 1"
    And I should see "[TEST] link 2"
    And I should see "[TEST] Topic 1"
    And I should see "[TEST] Topic 2"

  @security
  Scenario: XSS - Campaign
    Given I am an anonymous user
    And the following fields for the "civictheme_campaign" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page Campaign test 1" in the field "title":
      | field_c_p_title            | <script id="test-campaign--field_c_p_title">alert('[TEST] Campaign field_c_p_title')</script>                                                                            |
      | field_c_p_theme            | light                                                                                            |
      | field_c_p_content:value    | <script id="test-campaign--field_c_p_content">alert('[TEST] Campaign field_c_p_content')</script>                                                                                     |
      | field_c_p_content:format   | civictheme_rich_text                                                                             |
      | field_c_p_vertical_spacing | both                                                                                             |
      | field_c_p_date             | 2021-04-29                                                                                       |
      | field_c_p_topics           | [TEST] Topic 1, [TEST] Topic 2                                                                   |
      | field_c_p_links            | title: "<script id=\"test-campaign--field_c_p_link--0\">alert('field_c_p_link--0');</script>", uri: "https://example.com/link1"; title: "<script id=\"test-campaign--field_c_p_link--1\">alert('field_c_p_link--1');</script>", uri: "https://example.com/link2" |
      | field_c_p_image            | [TEST] CivicTheme Image                                                                          |
      | field_c_p_image_position   | right                                                                                            |

    When I visit the "civictheme_page" content page with the title "[TEST] Page Campaign test 1"
    And I should see an ".ct-campaign" element
    And I should see an ".ct-campaign.ct-theme-light" element
    And I should not see an "script#test-campaign--field_c_p_title" element
    And I should see "alert('[TEST] Campaign field_c_p_title')"
    And I should see an ".ct-campaign__content" element
    And I should not see an "script#test-campaign--field_c_p_content" element
    And I should see "alert('[TEST] Campaign field_c_p_content')"
    And I should not see an "script#test-campaign--field_c_p_link--0" element
    And I should see "field_c_p_link--0"
    And I should not see an "script#test-campaign--field_c_p_link--1" element
    And I should see "field_c_p_link--1"
