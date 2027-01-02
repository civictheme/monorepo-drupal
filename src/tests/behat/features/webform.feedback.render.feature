@p0 @civictheme @webform @test
Feature: Webform render

  @javascript
  Scenario: Form inputs are correctly validated
    Given I am an anonymous user
    When I visit "/feedback"
    And I should see 3 ".ct-progress-indicator__step" elements
    And I should see "Personal information"
    And I should see "Additional information"
    And I should see an "[name='name']" element
    And I should see an "[name='email']" element
    And I should see an "[name='message']" element
    And I fill in "Your Name" with "[TEST] Name"
    And I fill in "Your Email" with "test@email.com"
    And I fill in "edit-message" with "[TEST] Message"
    And I should see the button "Next >"
    And I should not see the button "< Previous"
    And I press "Next >"
    And I should not see an "[name='name']" element
    And I should not see an "[name='email']" element
    And I should not see an "[name='message']" element
    And I should see an "[name='reason']" element
    And I should see "Reason for Contacting"
    And I should see "Subscribe to Newsletter"
    And I should see "Preferred Contact Method"
    And I should not see the button "Next >"
    And I should see the button "< Previous"
    Then I select "support" from "reason"
    And I should see an "[name='support_ticket_number']" element
    And the element "[name='how_did_you_hear']" should not be displayed
    Then I select "general" from "reason"
    And the element "[name='support_ticket_number']" should not be displayed
    And I should see an "[name='how_did_you_hear']" element
    And I should see the button "Submit"

