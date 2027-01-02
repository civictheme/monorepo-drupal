@p0 @civictheme @civictheme_map
Feature: Map render

  Background:
    Given the following "civictheme_page" content exists:
      | title                 | status | moderation_state |
      | [TEST] Page map test  | 1      | published        |
      | [TEST] Page map test2 | 1      | published        |

  Scenario: Map light without background
    Given I am an anonymous user
    And the following fields for the "civictheme_map" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page map test" in the field "title":
      | field_c_p_address          | Australia                                                                                         |
      | field_c_p_theme            | light                                                                                             |
      | field_c_p_vertical_spacing | both                                                                                              |
      | field_c_p_background       | 0                                                                                                 |
      | field_c_p_embed_url        | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=australia&t=&z=3&ie=UTF8&iwloc=&output=embed" |
      | field_c_p_view_link        | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=Australia" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page map test"
    Then I should see an ".ct-map" element
    And I should see an ".ct-map.ct-theme-light" element
    And I should see an ".ct-map.ct-vertical-spacing-inset--both" element
    And I should not see an ".ct-map.ct-theme-dark" element
    And I should not see an ".ct-map--with-background" element
    And I should see an ".ct-map__canvas" element
    And I should see an "iframe.ct-iframe.ct-theme-light" element
    And I should see an ".ct-map__link" element
    And I should see "Australia"
    And the link "View in Google Maps" with the href "https://maps.google.com/maps?q=Australia" should exist

  Scenario: Map dark with background
    Given I am an anonymous user
    And the following fields for the "civictheme_map" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page map test2" in the field "title":
      | field_c_p_address    | Australia                                                                                         |
      | field_c_p_theme      | dark                                                                                              |
      | field_c_p_background | 1                                                                                                 |
      | field_c_p_embed_url  | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=australia&t=&z=3&ie=UTF8&iwloc=&output=embed" |
      | field_c_p_view_link  | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=Australia" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page map test2"
    Then I should see an ".ct-map" element
    And I should see an ".ct-map.ct-theme-dark" element
    And I should not see an ".ct-map.ct-theme-light" element
    And I should see an ".ct-map--with-background" element
    And I should see an ".ct-map__canvas" element
    And I should see an "iframe.ct-iframe" element
    And I should see an ".ct-map__link" element
    And I should see "Australia"
    And the link "View in Google Maps" with the href "https://maps.google.com/maps?q=Australia" should exist

  @security @security-review-required
  Scenario:XSS - Map
    Given I am an anonymous user
    And the following fields for the "civictheme_map" paragraph exist in the field "field_c_n_components" within the "civictheme_page" "node" entity with the value "[TEST] Page map test" in the field "title":
      | field_c_p_address          | ><script id="test-map--field_c_p_address">alert('[TEST] Map field_c_p_address')</script>                                                                                         |
      | field_c_p_theme            | light                                                                                             |
      | field_c_p_vertical_spacing | both                                                                                              |
      | field_c_p_background       | 0                                                                                                 |
      | field_c_p_embed_url        | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=australia&t=&z=3&ie=UTF8&iwloc=&output=embed" |
      | field_c_p_view_link        | title: "[TEST] link 1", uri: "https://maps.google.com/maps?q=Australia" |

    When I visit the "civictheme_page" content page with the title "[TEST] Page map test"
    Then I should see an ".ct-map" element
    And I should see an ".ct-map.ct-theme-light" element
    And I should not see an "script#test-map--field_c_p_address" element
    And I should see an "iframe[title*='[TEST] Map field_c_p_address']" element
