@p0 @civictheme @block_type @block_civictheme_banner
Feature: Banner render

  Background:
    Given the following managed files exist:
      | filename       | uri                                     | path           |
      | test_image.jpg | public://civictheme_test/test_image.jpg | test_image.jpg |
      | image.jpg      | public://civictheme_test/image.jpg      | image.jpg      |

    And the following "civictheme_image" media exist:
      | name                            | field_c_m_image | moderation_state |
      | [TEST] CivicTheme Block Image   | public://civictheme_test/test_image.jpg | published        |
      | [TEST] CivicTheme Content Image | public://civictheme_test/image.jpg | published        |

    And the following "civictheme_page" content exists:
      | title                            | status | field_c_n_banner_type | field_c_n_banner_featured_image | moderation_state |
      | [TEST] Page banner test          | 1      |                       |                                 | published        |
      | [TEST] Page banner override test | 1      | large                 | [TEST] CivicTheme Content Image | published        |

  Scenario: CivicTheme Page banner with default values.
    Given I am an anonymous user
    When I visit the "civictheme_page" content page with the title "[TEST] Page banner test"

  Scenario: CivicTheme Page banner with override values.
    Given I am an anonymous user
    When I visit the "civictheme_page" content page with the title "[TEST] Page banner override test"
    And I should see an ".ct-banner__featured-image" element
    And I should see an ".ct-banner--decorative" element
