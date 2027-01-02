@p1 @civictheme @publishing_workflow
Feature: Publishing workflow

  Scenario: Verify the Publishing workflow for civictheme_page
    Given I am logged in as a user with the role "Content Author"
    When I visit "node/add/civictheme_page"
    And I fill in "Title" with "TEST Page Publishing workflow"
    And I select "draft" from "edit-moderation-state-0-state"
    And I press "Save"

    When I visit "/admin/content/moderated"
    Then I should see the text "TEST Page Publishing workflow" in the row containing "Draft"
    And I follow "TEST Page Publishing workflow"
    And I select "needs_review" from "edit-new-state"
    And I press "Apply"

    Given I am an anonymous user
    When I visit the "civictheme_page" content page with the title "TEST Page Publishing workflow"
    Then the response status code should be 403

    Given I am logged in as a user with the role "Content Approver"
    When I visit "/admin/content/moderated"
    Then I should see the text "TEST Page Publishing workflow" in the row containing "Needs Review"
    And I follow "TEST Page Publishing workflow"
    And I select "published" from "edit-new-state"
    And I press "Apply"

    Given I am an anonymous user
    When I visit the "civictheme_page" content page with the title "TEST Page Publishing workflow"
    Then the response status code should be 200

    Given I am logged in as a user with the role "Content Author, Content Approver"
    When I visit the "civictheme_page" content edit page with the title "TEST Page Publishing workflow"
    And I select "archived" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_page" content page with the title "TEST Page Publishing workflow"
    Then the response status code should be 403

  Scenario: Verify the Publishing workflow for civictheme_alert
    Given I am logged in as a user with the role "Content Author"
    When I visit "node/add/civictheme_alert"
    And I fill in "Title" with "TEST Alert Publishing workflow"
    And I fill in "Message" with "TEST Message"
    And I select "error" from "edit-field-c-n-alert-type"
    And I select "draft" from "edit-moderation-state-0-state"
    And I press "Save"

    When I visit "/admin/content/moderated"
    Then I should see the text "TEST Alert Publishing workflow" in the row containing "Draft"
    Given I follow the link "Edit" in the row containing "TEST Alert Publishing workflow"
    And I select "needs_review" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_alert" content page with the title "TEST Alert Publishing workflow"
    Then the response status code should be 403

    Given I am logged in as a user with the role "Content Author, Content Approver"
    When I visit "/admin/content/moderated"
    Then I should see the text "TEST Alert Publishing workflow" in the row containing "Needs Review"
    Given I follow the link "Edit" in the row containing "TEST Alert Publishing workflow"
    And I select "published" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_alert" content page with the title "TEST Alert Publishing workflow"
    Then the response status code should be 200

    Given I am logged in as a user with the role "Content Author, Content Approver"
    When I visit the "civictheme_alert" content edit page with the title "TEST Alert Publishing workflow"
    And I select "archived" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_alert" content page with the title "TEST Alert Publishing workflow"
    Then the response status code should be 403
  
  Scenario: Verify the Publishing workflow for civictheme_event
    Given I am logged in as a user with the role "Content Author"
    When I visit "node/add/civictheme_event"
    And I fill in "Title" with "TEST Event Publishing workflow"
    And I fill in "Body" with "TEST Body"
    And I fill in "edit-field-c-n-location-0-subform-field-c-p-address-0-value" with "Address 1"
    And I fill in "edit-field-c-n-location-0-subform-field-c-p-embed-url-0-uri" with "https://maps.google.com/maps?q=australia&t=&z=3&ie=UTF8&iwloc=&output=embed"
    And I select "draft" from "edit-moderation-state-0-state"
    And I press "Save"

    When I visit "/admin/content/moderated"
    Then I should see the text "TEST Event Publishing workflow" in the row containing "Draft"
    Given I follow the link "Edit" in the row containing "TEST Event Publishing workflow"
    And I select "needs_review" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_event" content page with the title "TEST Event Publishing workflow"
    Then the response status code should be 403

    Given I am logged in as a user with the role "Content Author, Content Approver"
    When I visit "/admin/content/moderated"
    Then I should see the text "TEST Event Publishing workflow" in the row containing "Needs Review"
    Given I follow the link "Edit" in the row containing "TEST Event Publishing workflow"
    And I select "published" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_event" content page with the title "TEST Event Publishing workflow"
    Then the response status code should be 200

    Given I am logged in as a user with the role "Content Author, Content Approver"
    When I visit the "civictheme_event" content edit page with the title "TEST Event Publishing workflow"
    And I select "archived" from "edit-moderation-state-0-state"
    And I press "Save"

    Given I am an anonymous user
    When I visit the "civictheme_event" content page with the title "TEST Event Publishing workflow"
    Then the response status code should be 403
