@p0 @civictheme @civictheme_linkit @skipped
Feature: Linkit works correctly on pages

  Background:
    Given the following managed files exist:
      | filename     | uri                                   | path         |
      | test_pdf.pdf | public://civictheme_test/test_pdf.pdf | test_pdf.pdf |

    And the following "civictheme_document" media exist:
      | name                | field_c_m_document | moderation_state |
      | TEST CivicTheme PDF | public://civictheme_test/test_pdf.pdf | published        |

    And the following "civictheme_page" content exists:
      | title            | status | moderation_state |
      | TEST Page Linkit | 1      | published        |

    And the following "civictheme_event" content exists:
      | title             | status | moderation_state |
      | TEST Event Linkit | 1      | published        |

  @javascript
  Scenario: Check if Linkit can lookup for Page Content.
    Given I am logged in as a user with the role "Site Administrator"
    When I visit "node/add/civictheme_page"
    And I fill in "Title" with "TEST Page linkit render"
    When I press "field_c_n_components_civictheme_content_add_more"
    And I wait for AJAX to finish

    And I scroll to an element with id "edit-field-c-n-show-toc-value"
    When I click on the element "[data-cke-tooltip-text^=Link]"
    And I wait for 2 seconds
    And I fill in the following:
      | Link URL | TEST Page Linkit |
    Then I press the key "down" on the element ".ck-link-form .ck-input"
    And I wait for 2 seconds
    And save screenshot
    Then I click on the element ".linkit-result-line.ui-menu-item"
    Then I click on the element ".ck-button-save"
    And I wait for 2 seconds
    And I select "Published" from "edit-moderation-state-0-state"
    And I press "Save"

    When I visit the "civictheme_page" content page with the title "TEST Page linkit render"
    And I should see an ".ct-basic-content a[title='TEST Page Linkit']" element

  @javascript
  Scenario: Check if Linkit can lookup for Event Content.
    Given I am logged in as a user with the role "Site Administrator"
    When I visit "node/add/civictheme_page"
    And I fill in "Title" with "TEST Event linkit render"
    When I press "field_c_n_components_civictheme_content_add_more"
    And I wait for AJAX to finish

    And I scroll to an element with id "edit-field-c-n-show-toc-value"
    When I click on the element "[data-cke-tooltip-text^=Link]"
    And I wait for 2 seconds
    And I fill in the following:
      | Link URL | TEST Event Linkit |
    Then I press the key "down" on the element ".ck-link-form .ck-input"
    And I wait for 2 seconds
    And save screenshot
    Then I click on the element ".linkit-result-line.ui-menu-item"
    Then I click on the element ".ck-button-save"
    And I wait for 2 seconds
    And I select "Published" from "edit-moderation-state-0-state"
    And I press "Save"

    When I visit the "civictheme_page" content page with the title "TEST Event linkit render"
    And I should see an ".ct-basic-content a[title='TEST Event Linkit']" element

  @javascript
  Scenario: Check if Linkit can lookup for Document Media.
    Given I am logged in as a user with the role "Site Administrator"
    When I visit "node/add/civictheme_page"
    And I fill in "Title" with "TEST Document Media linkit render"
    When I press "field_c_n_components_civictheme_content_add_more"
    And I wait for AJAX to finish

    And I scroll to an element with id "edit-field-c-n-show-toc-value"
    When I click on the element "[data-cke-tooltip-text^=Link]"
    And I wait for 2 seconds
    And I fill in the following:
      | Link URL | TEST CivicTheme PDF |
    Then I press the key "down" on the element ".ck-link-form .ck-input"
    And I wait for 2 seconds
    And save screenshot
    Then I click on the element ".linkit-result-line.ui-menu-item"
    Then I click on the element ".ck-button-save"
    And I wait for 2 seconds
    And I select "Published" from "edit-moderation-state-0-state"
    And I press "Save"

    When I visit the "civictheme_page" content page with the title "TEST Document Media linkit render"
    And I should see an ".ct-basic-content a[title='TEST CivicTheme PDF']" element
