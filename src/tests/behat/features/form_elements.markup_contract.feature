@p1 @civictheme @form_contract
Feature: Form element markup contract

  Baseline assertions for form element markup: attributes, classes, label
  association and fieldset structure. These capture behaviour that is correct
  today and must keep passing unchanged through the form rendering refactor.

  Scenario: Text-like webform elements associate labels with controls
    Given I go to "form/civictheme-test-webform-fields"
    Then the field with id "edit-text-field" should have an associated label displayed before it
    And the field with id "edit-email" should have an associated label displayed before it
    And the field with id "edit-telephone" should have an associated label displayed before it
    And the field with id "edit-number" should have an associated label displayed before it
    And the field with id "edit-url" should have an associated label displayed before it
    And the field with id "edit-textarea" should have an associated label displayed before it
    And the field with id "edit-color" should have an associated label displayed before it
    And the field with id "edit-date" should have an associated label displayed before it
    And the field with id "edit-select" should have an associated label displayed before it
    And the field with id "edit-entity-autocomplete" should have an associated label displayed before it
    And the field with id "edit-file-upload" should have an associated label displayed before it
    And the element "input#edit-text-field" should have a "name" attribute equal to "text_field"
    And the element "input#edit-text-field" should have a "data-drupal-selector" attribute equal to "edit-text-field"
    And the element "input#edit-text-field" with the attribute "class" and a value containing "ct-textfield" should exist
    And the element "textarea#edit-textarea" with the attribute "class" and a value containing "ct-textarea" should exist

  Scenario: Option groups render fieldsets with legends and item labels
    Given I go to "form/civictheme-test-webform-fields"
    Then the element "fieldset#edit-checkboxes--wrapper" should contain a legend as its first child
    And the element "fieldset#edit-radios--wrapper" should contain a legend as its first child
    And the field with id "edit-checkboxes-all" should have an associated label displayed after it
    And the element "#edit-checkboxes input[type=checkbox]" with the attribute "class" and a value containing "ct-checkbox" should exist
    And the element "#edit-radios input[type=radio]" with the attribute "class" and a value containing "ct-radio" should exist

  Scenario: Select elements render their options with values
    Given I go to "form/civictheme-test-webform-fields"
    Then the element "select#edit-select" should have a "name" attribute equal to "select"
    And the element "select#edit-select option[value=Afghanistan]" should have a "value" attribute equal to "Afghanistan"

  Scenario: Display-only webform markup elements render as basic content, not fields
    Given I go to "form/civictheme-test-webform-fields"
    Then the element "#edit-advanced-html-text" with the attribute "class" and a value containing "ct-basic-content" should exist
    And the element "#edit-advanced-html-text" with the attribute "class" and a value containing "js-form-item" should exist
    And I should not see a "#edit-advanced-html-text.ct-field" element
    And I should not see a "#edit-advanced-html-text .container" element
    And I should not see a "#edit-markup-container .container" element
    And the element "#edit-basic-markup" with the attribute "class" and a value containing "js-form-item" should exist
    And I should see a "#edit-basic-markup > .ct-basic-content" element
    And I should not see a "#edit-basic-markup .container" element
    And I should not see a ".ct-basic-content .ct-basic-content" element
    And the element "hr#edit-horizontal-rule" with the attribute "class" and a value containing "ct-horizontal-rule" should exist
    And I should see "Webform warning message content." in the ".ct-message .ct-message__content" element
    And I should not see a ".ct-message .container" element

  Scenario: Webform composites and display elements render through CivicTheme components
    Given I go to "form/civictheme-test-webform-fields"
    Then I should see "Indicates required field" in the ".ct-webform-required" element
    And the element "section#edit-section-elements" with the attribute "class" and a value containing "ct-webform-section" should exist
    And I should see "Section title" in the "section#edit-section-elements h2.ct-heading" element
    And the element "section#edit-section-elements .ct-webform-section__description" with the attribute "class" and a value containing "ct-field-description" should exist
    And the field with id "edit-section-text-field" should have an associated label displayed before it
    And I should see a ".js-form-item-text-field .ct-tooltip button.ct-tooltip__button" element
    And I should not see a ".js-form-item-text-field label .ct-tooltip" element
    And the element "#edit-email--more" with the attribute "class" and a value containing "ct-webform-more" should exist
    And the element "#edit-email--more a" with the attribute "class" and a value containing "ct-link" should exist
    And I should see a "#edit-email--more--content .ct-basic-content" element
    And I should see a ".js-form-item-computed-token .ct-basic-content" element
    And I should see a ".js-form-item-computed-twig .ct-basic-content" element

  Scenario: Required enquiry fields carry the required attribute and marker
    Given I go to "enquiry"
    Then the element "input#edit-first-name" should have a "required" attribute
    And the element "input#edit-email" should have a "required" attribute
    And the element "textarea#edit-enquiry" should have a "required" attribute
    And I should see "(required)" in the "label[for=edit-first-name]" element
    And the element "[data-drupal-selector=edit-actions-submit]" with the attribute "class" and a value containing "ct-button" should exist
    And the element "[data-drupal-selector=edit-actions-submit]" should have a "value" attribute equal to "Send"

  Scenario: Submitting the enquiry form empty renders field-level error messages
    Given I go to "enquiry"
    When I press "Send"
    Then I should see "Your first name is required."
    And the element "input#edit-first-name" should have an "aria-invalid" attribute equal to "true"
    And the element "#edit-first-name--error-message" with the attribute "class" and a value containing "ct-field-message" should exist
    And the element "input#edit-first-name" with the attribute "class" and a value containing "ct-textfield--is-invalid" should exist
