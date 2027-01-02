@p0 @civictheme @civictheme_theme_settings @civictheme_theme_settings_components @wip
Feature: Components settings are available in the theme settings

  Background:
    Given the following managed files exist:
      | filename                    | uri                                                  | path           |
      | logo_light_desktop.jpg      | public://civictheme_test/logo_light_desktop.jpg      | test_image.jpg |
      | logo_light_mobile.jpg       | public://civictheme_test/logo_light_mobile.jpg       | test_image.jpg |
      | logo_dark_desktop.jpg       | public://civictheme_test/logo_dark_desktop.jpg       | test_image.jpg |
      | logo_dark_mobile.jpg        | public://civictheme_test/logo_dark_mobile.jpg        | test_image.jpg |
      | footer_background_image.jpg | public://civictheme_test/footer_background_image.jpg | test_image.jpg |

  Scenario: The CivicTheme theme settings form has Component fields
    Given I am logged in as a user with the role "Site Administrator"
    When I visit current theme settings page

    And I should not see an "input#edit-toggle-node-user-picture" element
    And I should not see an "input#edit-toggle-comment-user-picture" element
    And I should not see an "input#edit-toggle-comment-user-verification" element
    And I should see an "input#edit-toggle-favicon" element

    And the field "Image path for Primary Light logo for Desktop" should exist
    And I should see an "input#edit-components-logo-primary-light-desktop-path" element
    And I should not see an "input#edit-components-logo-primary-light-desktop-path.required" element

    And the field "Image path for Primary Light logo for Mobile" should exist
    And I should see an "input#edit-components-logo-primary-light-mobile-path" element
    And I should not see an "input#edit-components-logo-primary-light-mobile-path.required" element

    And the field "Image path for Primary Dark logo for Desktop" should exist
    And I should see an "input#edit-components-logo-primary-dark-desktop-path" element
    And I should not see an "input#edit-components-logo-primary-dark-desktop-path.required" element

    And the field "Image path for Primary Dark logo for Mobile" should exist
    And I should see an "input#edit-components-logo-primary-dark-mobile-path" element
    And I should not see an "input#edit-components-logo-primary-dark-mobile-path.required" element

    And the field "Image path for Secondary Light logo for Desktop" should exist
    And I should see an "input#edit-components-logo-secondary-light-desktop-path" element
    And I should not see an "input#edit-components-logo-secondary-light-desktop-path.required" element

    And the field "Image path for Secondary Light logo for Mobile" should exist
    And I should see an "input#edit-components-logo-secondary-light-mobile-path" element
    And I should not see an "input#edit-components-logo-secondary-light-mobile-path.required" element

    And the field "Image path for Secondary Dark logo for Desktop" should exist
    And I should see an "input#edit-components-logo-secondary-dark-desktop-path" element
    And I should not see an "input#edit-components-logo-secondary-dark-desktop-path.required" element

    And the field "Image path for Secondary Dark logo for Mobile" should exist
    And I should see an "input#edit-components-logo-secondary-dark-mobile-path" element
    And I should not see an "input#edit-components-logo-secondary-dark-mobile-path.required" element

    And the field 'Primary logo image "alt" text' should exist
    And I should see an "input[name='components[logo][primary][image_alt]']" element
    And I should not see an "input#edit-components-logo-primary-image-alt.required" element

    And the field 'Secondary logo image "alt" text' should exist
    And I should see an "input[name='components[logo][secondary][image_alt]']" element
    And I should not see an "input#edit-components-logo-secondary-image-alt.required" element

    And I should see "Theme"
    And I should see an "input[name='components[header][theme]']" element
    And I should see an "#edit-components-header-theme--wrapper.required" element

    And I should see "Content"
    And I should see an "input[name='components[site_slogan][content]']" element
    And I should not see an "#edit-components-site-slogan-content.required" element

    And I should see "Theme"
    And I should see an "input[name='components[footer][theme]']" element
    And I should see an "#edit-components-footer-theme--wrapper.required" element

    And the field "Footer background image path" should exist
    And should see an "input#edit-components-footer-background-image-path" element
    And should not see an "input#edit-components-footer-background-image-path.required" element

    And I should see "Primary navigation"
    And I should see an "select[name='components[navigation][primary_navigation][dropdown]']" element
    And I should see an "select[name='components[navigation][primary_navigation][dropdown]'].required" element

    And I should see "Number of columns in the drawer row"
    And I should see an "input[name='components[navigation][primary_navigation][dropdown_columns]']" element
    And I should not see an "input[name='components[navigation][primary_navigation][dropdown_columns]'].required" element

    And I should see "Fill width of the last drawer column"
    And I should see an "input[name='components[navigation][primary_navigation][dropdown_columns_fill]']" element
    And I should not see an "input[name='components[navigation][primary_navigation][dropdown_columns_fill]'].required" element

    And I should see "Animate"
    And I should see an "input[name='components[navigation][primary_navigation][is_animated]']" element
    And I should not see an "input[name='components[navigation][primary_navigation][is_animated]'].required" element

    And I should see "Secondary navigation"
    And I should see an "select[name='components[navigation][secondary_navigation][dropdown]']" element
    And I should see an "select[name='components[navigation][secondary_navigation][dropdown]'].required" element

    And I should see "Number of columns in the drawer row"
    And I should see an "input[name='components[navigation][secondary_navigation][dropdown_columns]']" element
    And I should not see an "input[name='components[navigation][secondary_navigation][dropdown_columns]'].required" element

    And I should see "Fill width of the last drawer column"
    And I should see an "input[name='components[navigation][secondary_navigation][dropdown_columns_fill]']" element
    And I should not see an "input[name='components[navigation][secondary_navigation][dropdown_columns_fill]'].required" element

    And I should see "Animate"
    And I should see an "input[name='components[navigation][secondary_navigation][is_animated]']" element
    And I should not see an "input[name='components[navigation][secondary_navigation][is_animated]'].required" element

    And I should see "Open links in a new window"
    And should see an "input#edit-components-link-new-window" element
    And should not see an "#edit-components-link-new-window.required" element

    And I should see "Open external links in a new window"
    And should see an "input#edit-components-link-external-new-window" element
    And should not see an "#edit-components-link-external-new-window.required" element

    And the field "Override external link domains" should exist
    And should see an "textarea#edit-components-link-external-override-domains" element
    And should not see an "textarea#edit-components-link-external-override-domains.required" element

    And I should see "Theme"
    And I should see an "input[name='components[skip_link][theme]']" element
    And I should see an "#edit-components-skip-link-theme--wrapper.required" element

  Scenario: The CivicTheme theme settings verify custom logo configuration with a stream wrapper
    Given I am logged in as a user with the role "Site Administrator"
    And I visit current theme settings page

    When I fill in "Image path for Primary Light logo for Desktop" with "public://civictheme_test/logo_light_desktop.jpg"
    And I fill in "Image path for Primary Light logo for Mobile" with "public://civictheme_test/logo_light_mobile.jpg"
    And I fill in "Image path for Primary Dark logo for Desktop" with "public://civictheme_test/logo_dark_desktop.jpg"
    And I fill in "Image path for Primary Dark logo for Mobile" with "public://civictheme_test/logo_dark_mobile.jpg"
    And I choose the radio button "edit-components-header-theme-light"
    And I choose the radio button "edit-components-header-logo-type-default"
    And I choose the radio button "edit-components-footer-theme-dark"
    And I choose the radio button "edit-components-footer-logo-type-default"
    And I fill in "Footer background image path" with "public://civictheme_test/footer_background_image.jpg"
    And I press "Save configuration"

    Then I should see "The configuration options have been saved."
    And I go to the homepage
    And the element ".ct-header .ct-logo .ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_light_desktop.jpg" should exist
    And the element ".ct-header .ct-logo .ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_light_mobile.jpg" should exist
    And the element ".ct-logo .ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_dark_desktop.jpg" should exist
    And the element ".ct-logo .ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_dark_mobile.jpg" should exist

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  Scenario: The CivicTheme theme settings verify custom logo configuration with static assets
    Given I am logged in as a user with the role "Site Administrator"
    And I visit current theme settings page

    When I fill in "Image path for Primary Light logo for Desktop" with "sites/default/files/civictheme_test/logo_light_desktop.jpg"
    And I fill in "Image path for Primary Light logo for Mobile" with "sites/default/files/civictheme_test/logo_light_mobile.jpg"
    And I fill in "Image path for Primary Dark logo for Desktop" with "sites/default/files/civictheme_test/logo_dark_desktop.jpg"
    And I fill in "Image path for Primary Dark logo for Mobile" with "sites/default/files/civictheme_test/logo_dark_mobile.jpg"
    And I fill in "Footer background image path" with "sites/default/files/civictheme_test/footer_background_image.jpg"
    And I press "Save configuration"

    Then I should see "The configuration options have been saved."
    And I go to the homepage
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_light_desktop.jpg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_light_mobile.jpg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_dark_desktop.jpg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_dark_mobile.jpg" should exist

    # Assert with static assets prefixed with '/'.
    Given I am logged in as a user with the role "Site Administrator"
    And I visit current theme settings page

    When I fill in "Image path for Primary Light logo for Desktop" with "/sites/default/files/civictheme_test/logo_light_desktop.jpg"
    And I fill in "Image path for Primary Light logo for Mobile" with "/sites/default/files/civictheme_test/logo_light_mobile.jpg"
    And I fill in "Image path for Primary Dark logo for Desktop" with "/sites/default/files/civictheme_test/logo_dark_desktop.jpg"
    And I fill in "Image path for Primary Dark logo for Mobile" with "/sites/default/files/civictheme_test/logo_dark_mobile.jpg"
    And I fill in "Image path for Secondary Light logo for Desktop" with "/sites/default/files/civictheme_test/logo_light_desktop.jpg"
    And I fill in "Image path for Secondary Light logo for Mobile" with "/sites/default/files/civictheme_test/logo_light_mobile.jpg"
    And I fill in "Image path for Secondary Dark logo for Desktop" with "/sites/default/files/civictheme_test/logo_dark_desktop.jpg"
    And I fill in "Image path for Secondary Dark logo for Mobile" with "/sites/default/files/civictheme_test/logo_dark_mobile.jpg"
    And I fill in "Footer background image path" with "/sites/default/files/civictheme_test/footer_background_image.jpg"
    And I press "Save configuration"

    Then I should see "The configuration options have been saved."
    And I go to the homepage
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_light_desktop.jpg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_light_mobile.jpg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_dark_desktop.jpg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/civictheme_test/logo_dark_mobile.jpg" should exist

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  Scenario: The CivicTheme theme settings verify custom logo configuration with image upload
    Given I am logged in as a user with the role "Site Administrator"
    And I visit current theme settings page

    When I attach the file "test_image_logo_light_desktop.jpg" to "Upload Primary Light logo for Desktop"
    And I attach the file "test_image_logo_light_mobile.jpg" to "Upload Primary Light logo for Mobile"
    And I attach the file "test_image_logo_dark_desktop.jpg" to "Upload Primary Dark logo for Desktop"
    And I attach the file "test_image_logo_dark_mobile.jpg" to "Upload Primary Dark logo for Mobile"
    And I choose the radio button "edit-components-header-theme-light"
    And I choose the radio button "edit-components-header-logo-type-default"
    And I choose the radio button "edit-components-footer-theme-dark"
    And I choose the radio button "edit-components-footer-logo-type-default"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  Scenario: The CivicTheme theme settings verify custom logo configuration with SVG image upload
    Given I am logged in as a user with the role "Site Administrator"
    And I visit current theme settings page

    When I attach the file "test_image_logo_svg_light_desktop.svg" to "Upload Primary Light logo for Desktop"
    And I attach the file "test_image_logo_svg_light_mobile.svg" to "Upload Primary Light logo for Mobile"
    And I attach the file "test_image_logo_svg_dark_desktop.svg" to "Upload Primary Dark logo for Desktop"
    And I attach the file "test_image_logo_svg_dark_mobile.svg" to "Upload Primary Dark logo for Mobile"
    And I choose the radio button "edit-components-header-theme-light"
    And I choose the radio button "edit-components-header-logo-type-default"
    And I choose the radio button "edit-components-footer-theme-dark"
    And I choose the radio button "edit-components-footer-logo-type-default"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."

    And I go to the homepage
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/test_image_logo_svg_light_desktop.svg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/test_image_logo_svg_light_mobile.svg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/test_image_logo_svg_dark_desktop.svg" should exist
    And the element ".ct-logo img.ct-image" with the attribute "src" and the value "/sites/default/files/test_image_logo_svg_dark_mobile.svg" should exist

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  Scenario: The CivicTheme theme settings External Links component validation works.
    Given I am logged in as a user with the role "Site Administrator"
    And I visit current theme settings page

    When I fill in "Override external link domains" with "http://exampleoverridden.com"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."

    When I fill in "Override external link domains" with "http//invaliddomain.com"
    And I press "Save configuration"
    Then I should not see "The configuration options have been saved."

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  Scenario: The CivicTheme theme settings Skip Link works.
    Given I am logged in as a user with the role "Site Administrator"

    When I visit current theme settings page
    And  I choose the radio button "edit-components-skip-link-theme-light"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."
    And I go to the homepage
    And I should see a ".ct-skip-link.ct-theme-light" element

    When I visit current theme settings page
    And I choose the radio button "edit-components-skip-link-theme-dark"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."
    And I go to the homepage
    And I should see a ".ct-skip-link.ct-theme-dark" element

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."

  Scenario: The CivicTheme theme settings to set site slogan.
    Given I am logged in as a user with the role "Site Administrator"

    When I visit current theme settings page
    When I fill in "components[site_slogan][content]" with "A design system by Salsa Digital - Updated"
    And I press "Save configuration"
    Then I should see "The configuration options have been saved."

    And I go to the homepage
    And I should see "A design system by Salsa Digital - Updated"

    # Reset settings.
    When I visit current theme settings page
    And I check "Confirm settings reset"
    And I press "reset_to_defaults"
    Then I should see "Theme configuration was reset to defaults."
