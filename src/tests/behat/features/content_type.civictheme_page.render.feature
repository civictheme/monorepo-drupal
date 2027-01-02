@p1 @civictheme @content_type @civictheme_page
Feature: CivicTheme Page content type render

  Ensure that Page content can be viewed correctly.

  Scenario: CivicTheme page revisions can be viewed without error
    Given I am logged in as a user with the role "Site Administrator"
    And the following "civictheme_page" content exists:
      | title                     | status | field_c_n_site_section | moderation_state |
      | [TEST] Page Revision test | 1      |                        | published        |
    When I visit the "civictheme_page" content edit page with the title "[TEST] Page Revision test"
    And I fill in "Title" with "[TEST] Page New Revision test"
    And I press "Save"
    And I follow "Revisions"
    And I click on the element ".node-revision-table .even a"
    And the response status code should be 200
    And I should see "[TEST] Page New Revision test"

  Scenario: CivicTheme page content type page can configure sidebar display
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                       | status | field_c_n_hide_sidebar | moderation_state |
      | [TEST] Page with sidebar    | 1      | 0                      | published        |
      | [TEST] Page without sidebar | 1      | 1                      | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with sidebar"
    And I should see "[TEST] Page with sidebar"
    And I should see a "aside.ct-layout__sidebar_top_left" element
    When I visit the "civictheme_page" content page with the title "[TEST] Page without sidebar"
    And I should see "[TEST] Page without sidebar"
    And I should not see an "aside.ct-layout__sidebar_top_left" element
    And I should not see an "aside.ct-layout__sidebar_bottom_left" element

  Scenario: CivicTheme page content type page can configure tags display
    Given I am an anonymous user
    And the following "civictheme_topics" terms exist:
      | name           |
      | [TEST] Topic 1 |
      | [TEST] Topic 2 |

    And the following "civictheme_page" content exists:
      | title                    | status | field_c_n_hide_tags | field_c_n_topics               | moderation_state |
      | [TEST] Page with tags    | 1      | 0                   | [TEST] Topic 1, [TEST] Topic 2 | published        |
      | [TEST] Page without tags | 1      | 1                   | [TEST] Topic 2, [TEST] Topic 2 | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with tags"
    And I should see "[TEST] Page with tags"
    And I should see an ".ct-tag-list span.ct-tag" element
    And I should see "[TEST] Topic 1"
    And I should see "[TEST] Topic 2"
    When I visit the "civictheme_page" content page with the title "[TEST] Page without tags"
    And I should see "[TEST] Page without tags"
    And I should not see an ".ct-tag-list span.ct-tag" element
    And I should not see "[TEST] Topic 1"
    And I should not see "[TEST] Topic 2"

  Scenario: CivicTheme page content type page breadcrumb theme can be overridden
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                        | status | field_c_n_banner_theme | moderation_state |
      | [TEST] Page breadcrumb light | 1      | light                  | published        |
      | [TEST] Page breadcrumb dark  | 1      | dark                   | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page breadcrumb light"
    And I should see "[TEST] Page breadcrumb light"
    And I should see an "nav.ct-breadcrumb.ct-theme-light" element
    And I should not see an "nav.ct-breadcrumb.ct-theme-dark" element
    When I visit the "civictheme_page" content page with the title "[TEST] Page breadcrumb dark"
    And I should see "[TEST] Page breadcrumb dark"
    And I should see an "nav.ct-breadcrumb.ct-theme-dark" element
    And I should not see an "nav.ct-breadcrumb.ct-theme-light" element

  Scenario: CivicTheme page content type page can configure Last updated date display
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                                      | status | field_c_n_show_last_updated | field_c_n_custom_last_updated | moderation_state |
      | [TEST] Page with date                      | 1      | 1                           | 2022-07-01                    | published        |
      | [TEST] Page with last updated date checked | 1      | 1                           |                               | published        |
      | [TEST] Page without date                   | 1      | 0                           | 2022-07-14                    | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with date"
    And I should see "[TEST] Page with date"
    And I should see an ".ct-banner__content-middle" element
    And I should see "Last updated: 1 Jul 2022"
    When I visit the "civictheme_page" content page with the title "[TEST] Page with last updated date checked"
    And I should see "[TEST] Page with last updated date checked"
    And I should see an ".ct-banner__content-middle" element
    And I should see "Last updated"
    When I visit the "civictheme_page" content page with the title "[TEST] Page without date"
    And I should see "[TEST] Page without date"
    And I should not see "Last updated"

  Scenario: CivicTheme page content type page can configure Last updated date display
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                    | status | field_c_n_show_last_updated | moderation_state |
      | [TEST] Page with date    | 1      | 1                           | published        |
      | [TEST] Page without date | 1      | 0                           | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with date"
    And I should see "[TEST] Page with date"
    And I should see an ".ct-banner__content-middle" element
    And I should see "Last updated"
    When I visit the "civictheme_page" content page with the title "[TEST] Page without date"
    And I should see "[TEST] Page without date"
    And I should not see "Last updated"

  Scenario: CivicTheme page content type page can configure breadcrumb display
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                          | status | field_c_n_banner_hide_breadcrumb | moderation_state |
      | [TEST] Page with breadcrumb    | 1      | 0                                | published        |
      | [TEST] Page without breadcrumb | 1      | 1                                | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with breadcrumb"
    And I should see an ".ct-banner__breadcrumb" element
    When I visit the "civictheme_page" content page with the title "[TEST] Page without breadcrumb"
    And I should not see an ".ct-banner__breadcrumb" element

  Scenario: CivicTheme page content type page can override banner title.
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                            | status | field_c_n_banner_title  | moderation_state |
      | [TEST] Page with Banner title    | 1      | [OVERRIDE] Banner title | published        |
      | [TEST] Page without Banner title | 1      |                         | published        |

    When I visit the "civictheme_page" content page with the title "[TEST] Page with Banner title"
    Then I should not see "[TEST] Page with Banner title" in the ".ct-banner__title" element
    And I should see "[OVERRIDE] Banner title" in the ".ct-banner__title" element
    When I visit the "civictheme_page" content page with the title "[TEST] Page without Banner title"
    Then I should see "[TEST] Page without Banner title" in the ".ct-banner__title" element

  Scenario: CivicTheme page content type page can configure Site sections
    Given the following "civictheme_site_sections" terms exist:
      | name                  |
      | [TEST] Site Section 1 |
    And the following "civictheme_page" content exists:
      | title                            | status | field_c_n_site_section | moderation_state |
      | [TEST] Page with Site section    | 1      | [TEST] Site Section 1  | published        |
      | [TEST] Page without Site section | 1      |                        | published        |
    And I am an anonymous user
    When I visit the "civictheme_page" content page with the title "[TEST] Page with Site section"
    And I should see "[TEST] Page with Site section"
    And I should see an "body.ct-site-section---test-site-section-1" element
    And I should see an ".ct-banner__site-section" element
    And I should see "[TEST] Site Section 1"
    When I visit the "civictheme_page" content page with the title "[TEST] Page without Site section"
    And I should see "[TEST] Page without Site section"
    And I should not see an ".ct-banner__site-section" element

  @security
  Scenario: XSS - Page
    Given I am an anonymous user
    And the following "civictheme_page" content exists:
      | title                            | status | field_c_n_banner_title  | moderation_state |
      | <script id=test-page--title>alert('[TEST] Page title')</script> | 1      | <script id="test-page--field_c_n_banner_title">alert('[TEST] Page field_c_n_banner_title')</script> | published        |
    When I visit the "civictheme_page" content page with the title "<script id=test-page--title>alert('[TEST] Page title')</script>"
    Then I should not see an "script#test-page--title" element
    And I should see "alert('[TEST] Page title')"
    And I should not see an "script#test-page--field_c_n_banner_title" element
    And I should see "alert('[TEST] Page field_c_n_banner_title')"
