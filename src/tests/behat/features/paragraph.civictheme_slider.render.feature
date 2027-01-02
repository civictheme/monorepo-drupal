@p0 @civictheme @civictheme_slider
Feature: Slider render

  Background:
    Given the following "civictheme_image" media exist:
      | name                 | field_c_m_image | moderation_state |
      | [TEST] Image Slide 1 | test_image.jpg  | published        |
      | [TEST] Image Slide 2 | test_image.jpg  | published        |

    And the following "civictheme_topics" terms exist:
      | name            |
      | [TEST] Topic 11 |
      | [TEST] Topic 12 |
      | [TEST] Topic 21 |
      | [TEST] Topic 22 |

    And the following "civictheme_page" content exists:
      | title                    | status | changed    | field_c_n_summary      | field_c_n_topics                 | field_c_n_thumbnail  | moderation_state |
      | [TEST] Page slider test  | 1      |            |                        |                                  |                      | published        |
      | [TEST] Page slider ref   | 1      |            |                        |                                  |                      | published        |
      | [TEST] Page slider ref 2 | 1      |            |                        |                                  |                      | published        |
      | [TEST] Page slider 1     | 1      | 2021-05-29 | [TEST] Summary slide 1 | [TEST] Topic 11, [TEST] Topic 12 | [TEST] Image Slide 1 | published        |
      | [TEST] Page slider 2     | 1      | 2021-05-30 | [TEST] Summary slide 2 | [TEST] Topic 21, [TEST] Topic 22 | [TEST] Image Slide 2 | published        |

    And the following "civictheme_event" content exists:
      | title              | status | changed                | field_c_n_summary      | field_c_n_thumbnail  | field_c_n_topics                 | field_c_n_date_range:value | field_c_n_date_range:end_value | moderation_state |
      | [TEST] Event 1 ref | 1      | [relative:-16 minutes] | [TEST] Summary slide 1 | [TEST] Image Slide 1 | [TEST] Topic 11, [TEST] Topic 12 | 2022-07-01T09:45:00        | 2022-08-14T11:30:00            | published        |


  @javascript
  Scenario: Slider, Slide light, background
    Given I am an anonymous user
    And the following fields for the "civictheme_slider" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page slider test" in the field "title":
      | field_c_p_title            | [TEST] Slider |
      | field_c_p_theme            | light         |
      | field_c_p_vertical_spacing | both          |
      | field_c_p_background       | 0             |
    And the following fields for the "civictheme_slider_slide" paragraph exist in the field "field_c_p_slides" within the "civictheme_slider" "paragraph" entity with the value "[TEST] Slider" in the field "field_c_p_title":
      | field_c_p_title          | [TEST] Slide 1 title                                                                                                                                        |
      | field_c_p_image          | [TEST] Image Slide 1                                                                                                                                        |
      | field_c_p_date           | 2021-04-29                                                                                                                                                  |
      | field_c_p_content:value  | <h2>[TEST] Slide 1 content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                        |
      | field_c_p_image_position | left                                                                                                                                                        |
      | field_c_p_links          | title: "[TEST] link 11", uri: "https://example.com/link11"; title: "[TEST] link 12", uri: "https://example.com/link12" |
      | field_c_p_topics         | [TEST] Topic 11, [TEST] Topic 12                                                                                                                            |
    And the following fields for the "civictheme_slider_slide" paragraph exist in the field "field_c_p_slides" within the "civictheme_slider" "paragraph" entity with the value "[TEST] Slider" in the field "field_c_p_title":
      | field_c_p_title          | [TEST] Slide 2 title                                                                                                                                        |
      | field_c_p_image          | [TEST] Image Slide 2                                                                                                                                        |
      | field_c_p_date           | 2021-04-30                                                                                                                                                  |
      | field_c_p_content:value  | <h2>[TEST] Slide 2 content</h2> <p>Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Curabitur arcu erat, accumsan id imperdiet et</p> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                        |
      | field_c_p_image_position | right                                                                                                                                                       |
      | field_c_p_links          | title: "[TEST] link 21", uri: "https://example.com/link21"; title: "[TEST] link 22", uri: "https://example.com/link22" |
      | field_c_p_topics         | [TEST] Topic 21, [TEST] Topic 22                                                                                                                            |

    When I visit the "civictheme_page" content page with the title "[TEST] Page slider test"
    And I wait for 5 second

    Then I should see "[TEST] Slider"
    And I should see an ".ct-slider" element
    And I should see an ".ct-slider.ct-theme-light" element
    And I should not see an ".ct-slider.ct-theme-dark" element
    And I should see an ".ct-slider.ct-vertical-spacing-inset--both" element

    And I should see "[TEST] Slide 1 title"
    And I should see "29 Apr 2021"
    And I should see "[TEST] Slide 1 content"
    And the link "[TEST] link 11" with the href "https://example.com/link11" should exist
    And the link "[TEST] link 12" with the href "https://example.com/link12" should exist
    And I should see "[TEST] Topic 11"
    And I should see "[TEST] Topic 12"
    And I should see the button "Previous"
    And I should see the button "Next"
    And I should see "Slide 1 of 2"

    When I press "Next"
    And I wait for 2 second

    Then I should see "[TEST] Slide 2 title"
    And I should see "30 Apr 2021"
    And I should see "[TEST] Slide 2 content"
    And the link "[TEST] link 21" with the href "https://example.com/link21" should exist
    And the link "[TEST] link 22" with the href "https://example.com/link22" should exist
    And I should see "[TEST] Topic 21"
    And I should see "[TEST] Topic 22"
    And I should see the button "Previous"
    And I should see the button "Next"
    And I should see "Slide 2 of 2"

  @javascript
  Scenario: Slider, Reference Page slide light, background
    Given I am an anonymous user
    And the following fields for the "civictheme_slider" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page slider ref" in the field "title":
      | field_c_p_title            | [TEST] Slider ref |
      | field_c_p_theme            | light             |
      | field_c_p_vertical_spacing | both              |
      | field_c_p_background       | 0                 |
    And the following fields for the "civictheme_slider_slide_ref" paragraph exist in the field "field_c_p_slides" within the "civictheme_slider" "paragraph" entity with the value "[TEST] Slider ref" in the field "field_c_p_title":
      | field_c_p_theme          | light                |
      | field_c_p_reference      | [TEST] Page slider 1 |
      | field_c_p_image_position | right                |
    And the following fields for the "civictheme_slider_slide_ref" paragraph exist in the field "field_c_p_slides" within the "civictheme_slider" "paragraph" entity with the value "[TEST] Slider ref" in the field "field_c_p_title":
      | field_c_p_theme          | light                |
      | field_c_p_reference      | [TEST] Page slider 2 |
      | field_c_p_link_text      | [TEST] Link          |
      | field_c_p_image_position | right                |

    When I visit the "civictheme_page" content page with the title "[TEST] Page slider ref"
    And I wait for 5 second

    Then I should see "[TEST] Page slider 1"
    And I should see "29 May 2021"
    And I should see "[TEST] Summary slide 1"
    And I should see "[TEST] Topic 11"
    And I should see "[TEST] Topic 12"

    And I should see the button "Previous"
    And I should see the button "Next"
    And I should see "Slide 1 of 2"

    When I press "Next"
    And I wait for 2 second

    Then I should see "[TEST] Page slider 2"
    And I should see "30 May 2021"
    And I should see "[TEST] Summary slide 2"
    And I should see "[TEST] Topic 21"
    And I should see "[TEST] Topic 22"
    And I should see "[TEST] Link"
    And I should see "Slide 2 of 2"

  @javascript
  Scenario: Slider, Reference Event slide light, background
    Given I am an anonymous user
    And the following fields for the "civictheme_slider" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page slider ref 2" in the field "title":
      | field_c_p_title            | [TEST] Slider ref |
      | field_c_p_theme            | light             |
      | field_c_p_vertical_spacing | both              |
      | field_c_p_background       | 0                 |
    And the following fields for the "civictheme_slider_slide_ref" paragraph exist in the field "field_c_p_slides" within the "civictheme_slider" "paragraph" entity with the value "[TEST] Slider ref" in the field "field_c_p_title":
      | field_c_p_theme          | light              |
      | field_c_p_reference      | [TEST] Event 1 ref |
      | field_c_p_image_position | right              |

    When I visit the "civictheme_page" content page with the title "[TEST] Page slider ref 2"
    And I wait for 5 second

    Then I should see "[TEST] Event 1 ref"
    And I should see "1 Jul 2022"
    And I should see "14 Aug 2022"
    And I should see "[TEST] Summary slide 1"
    And I should see "[TEST] Topic 11"
    And I should see "[TEST] Topic 12"

    And I should see the button "Previous"
    And I should see the button "Next"
    And I should see "Slide 1 of 1"

  @javascript @security
  Scenario:XSS - Slider
    Given the following "civictheme_image" media exist:
      | name                 | field_c_m_image | moderation_state |
      | [TEST] Image Slide 1 | test_image.jpg  | published        |

    And the following "civictheme_topics" terms exist:
      | name            |
      | [TEST] Topic 11 |

    And the following "civictheme_page" content exists:
      | title                    | status | changed    | field_c_n_summary      | field_c_n_topics                 | field_c_n_thumbnail  | moderation_state |
      | [TEST] Page slider test  | 1      |            |                        |                                  |                      | published        |

    Given I am an anonymous user
    And the following fields for the "civictheme_slider" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page slider test" in the field "title":
      | field_c_p_title            | [TEST] Slider |
      | field_c_p_theme            | light         |
      | field_c_p_vertical_spacing | both          |
      | field_c_p_background       | 0             |
    And the following fields for the "civictheme_slider_slide" paragraph exist in the field "field_c_p_slides" within the "civictheme_slider" "paragraph" entity with the value "[TEST] Slider" in the field "field_c_p_title":
      | field_c_p_title          | <script id="test-slider-slide--field_c_p_title">alert('[TEST] Slider slide field_c_p_title')</script>                                                                                                                                        |
      | field_c_p_image          | [TEST] Image Slide 1                                                                                                                                        |
      | field_c_p_date           | 2021-04-29                                                                                                                                                  |
      | field_c_p_content:value  | <script id="test-slider-slide--field_c_p_content">alert('[TEST] Slider slide field_c_p_content')</script> |
      | field_c_p_content:format | civictheme_rich_text                                                                                                                                        |
      | field_c_p_image_position | left                                                                                                                                                        |
      | field_c_p_links          | title: "<script id=\"test-slider-slide--field_c_p_link--0\">alert('field_c_p_link--0');</script>", uri: "https://example.com/link11"; title: "<script id=\"test-slider-slide--field_c_p_link--1\">alert('field_c_p_link--1');</script>", uri: "https://example.com/link12" |
      | field_c_p_topics         | [TEST] Topic 11                                                                                                                            |

    When I visit the "civictheme_page" content page with the title "[TEST] Page slider test"
    And I wait for 5 second
    Then I should see an ".ct-slider" element
    And I should not see an "script#test-slider-slide--field_c_p_title" element
    And I should see "alert('[TEST] Slider slide field_c_p_title')"
    And I should not see an "script#test-slider-slide--field_c_p_content" element
    And I should see "alert('[TEST] Slider slide field_c_p_content')"
    And I should not see an "script#test-slider-slide--field_c_p_link--0" element
    And I should see "field_c_p_link--0"
    And I should not see an "script#test-slider-slide--field_c_p_link--1" element
    And I should see "field_c_p_link--1"
