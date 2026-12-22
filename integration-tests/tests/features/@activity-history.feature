Feature: "Activity history" page

  Scenario: Land on the activity history page
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Activity history" page
    And I accept cookies
    Then the page title is prefixed with "Activity history - Page 1"
    And the page has the "change your password" link
    And the page has the "Back to Security" link
    And there is a list of activity history items
