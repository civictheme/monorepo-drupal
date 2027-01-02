@p0 @civictheme @content_type @civictheme_page
Feature: CivicTheme Page content type fields

  Scenario: Fields appear as expected
    Given I am logged in as a user with the role "Site Administrator"
    When I visit "node/add/civictheme_page"
    Then the response status code should be 200

    And the field "Title" should exist
    And should see an "[name='title[0][value]']" element
    And should see an "[name='title[0][value]'].required" element
    And should not see an "[name='title[0][value]'][disabled]" element

    And the field "Summary" should exist
    And should see an "[name='field_c_n_summary[0][value]']" element
    And should not see an "[name='field_c_n_summary[0][value]'].required" element
    And should not see an "[name='field_c_n_summary[0][value]'][disabled]" element

    And the field "Topics" should exist
    And should see an "[name='field_c_n_topics[0][target_id]']" element
    And should not see an "[name='field_c_n_topics[0][target_id]'].required" element
    And should not see an "[name='field_c_n_topics[0][target_id]'][disabled]" element

    And the field "Site section" should exist
    And should see an "[name='field_c_n_site_section']" element
    And should not see an "[name='field_c_n_site_section'].required" element
    And should not see an "[name='field_c_n_site_section'][disabled]" element

    And the field "Show Table of Contents" should exist
    And should see an "[name='field_c_n_show_toc[value]']" element
    And should not see an "[name='field_c_n_show_toc[value]'].required" element
    And should not see an "[name='field_c_n_show_toc[value]'][disabled]" element

    And I should see text matching "Components"
    And should see an "[name='field_c_n_components_civictheme_content_add_more']" element

    And I should see "Thumbnail"
    And should see an "[name='field_c_n_thumbnail[media_library_selection]']" element

    And the field "Vertical spacing" should exist
    And should see an "[name='field_c_n_vertical_spacing']" element
    And should see an "[name='field_c_n_vertical_spacing'].required" element
    And should not see an "[name='field_c_n_vertical_spacing'][disabled]" element

    And I should see "Hide sidebar"
    And should see an "[name='field_c_n_hide_sidebar[value]']" element

    And I should see "Hide tags"
    And should see an "[name='field_c_n_hide_tags[value]']" element

    And I should see "Banner type"
    And should see an "[name='field_c_n_banner_type']" element

    And I should see "Banner theme"
    And should see an "[name='field_c_n_banner_theme']" element

    And the field "Banner title" should exist
    And should see an "[name='field_c_n_banner_title[0][value]']" element
    And should not see an "[name='field_c_n_banner_title[0][value]'].required" element
    And should not see an "[name='field_c_n_banner_title[0][value]'][disabled]" element

    And the field "Hide breadcrumb" should exist
    And should see an "[name='field_c_n_banner_hide_breadcrumb[value]']" element

    And I should see "Banner background"
    And should see an "[name='field_c_n_banner_background[media_library_selection]']" element

    And the field "Banner background blend mode" should exist
    And should see an "[name='field_c_n_banner_blend_mode']" element
    And should see an "[name='field_c_n_banner_blend_mode'].required" element
    And should not see an "[name='field_c_n_banner_blend_mode'][disabled]" element

    And I should see "Banner featured image"
    And should see an "[name='field_c_n_banner_featured_image[media_library_selection]']" element

    And I should see text matching "Banner components"
    And should see an "input[name='field_c_n_banner_components_civictheme_content_add_more']" element

    And I should see text matching "Banner bottom components"
    And should see an "input[name='field_c_n_banner_components_bott_civictheme_content_add_more']" element

    And the field "Show Last updated date" should exist
    And I should see a "[name='field_c_n_show_last_updated[value]']" element
    And I should not see a "[name='field_c_n_show_last_updated[value]'].required" element
    And I should not see a "[name='field_c_n_show_last_updated[value]'][disabled]" element

    And I should see "Custom Last updated date"
    And I should see a "[name='field_c_n_custom_last_updated[0][value][date]']" element
    And I should not see a "[name='field_c_n_custom_last_updated[0][value][date]'].required" element
    And I should not see a "[name='field_c_n_custom_last_updated[0][value][date]'][disabled]" element
