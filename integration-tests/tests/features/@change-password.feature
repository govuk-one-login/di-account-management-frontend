Feature: Change password

  @failMobile
  Scenario: Change password from Security
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I click the "Security" link
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    Then the page meets our accessibility standards
    And the page title is prefixed with "Enter your current password"
    And I am shown a "Back" link with the href "/sign-in-details"
    And I am shown a "Cancel and go back" link with the href "/sign-in-details"
    And the page looks as expected
    Given I enter and submit my password "Pa55w0rd!"
    And I click the detail block "How to create a secure password"
    Then the page meets our accessibility standards
    And the page title is prefixed with "Enter your new password"
    And I am shown a "Cancel and go back" link with the href "/sign-in-details"
    And the page looks as expected
    Given I enter and submit my new password "N3wPa55w0rd!"
    Then the page meets our accessibility standards
    And the page title is prefixed with "You’ve changed your password"
    And the page looks as expected
    Given I click the "Back to sign in details" button
    When I click the "default" button
    Then the page title is prefixed with "Sign in details"

  Scenario: Change password from Activity history - Page 1
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Activity history" page
    And I click the "change your password" link
    Then the page title is prefixed with "Enter your current password"
    And I am shown a "Back" link with the href "/activity-history?page=1"
    And I am shown a "Cancel and go back" link with the href "/activity-history?page=1"
    Given I enter and submit my password "Pa55w0rd!"
    And I click the detail block "How to create a secure password"
    And the page title is prefixed with "Enter your new password"
    And I am shown a "Cancel and go back" link with the href "/activity-history?page=1"
    Given I enter and submit my new password "N3wPa55w0rd!"
    Then the page title is prefixed with "You’ve changed your password"
    Given I click the "Back to activity history" button
    When I click the "default" button
    Then the page title is prefixed with "Activity history - Page 1"

  Scenario: Change password from Activity history - Page 3
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Activity history" page
    And I click the "Page 3" link
    And I click the "change your password" link
    Then the page title is prefixed with "Enter your current password"
    And I am shown a "Back" link with the href "/activity-history?page=3"
    And I am shown a "Cancel and go back" link with the href "/activity-history?page=3"
    Given I enter and submit my password "Pa55w0rd!"
    And I click the detail block "How to create a secure password"
    And the page title is prefixed with "Enter your new password"
    And I am shown a "Cancel and go back" link with the href "/activity-history?page=3"
    Given I enter and submit my new password "N3wPa55w0rd!"
    Then the page title is prefixed with "You’ve changed your password"
    Given I click the "Back to activity history" button
    When I click the "default" button
    Then the page title is prefixed with "Activity history - Page 3"

  @noJs
  Scenario: Change password from Security without JavaScript
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I click the "Security" link
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    And the page title is prefixed with "Enter your current password"
    And I am shown a "Back" link with the href "/sign-in-details"
    And I am shown a "Cancel and go back" link with the href "/sign-in-details"
    And the page looks as expected
    Given I enter and submit my password "Pa55w0rd!"
    And I click the detail block "How to create a secure password"
    Then the page title is prefixed with "Enter your new password"
    And I am shown a "Cancel and go back" link with the href "/sign-in-details"
    And the page looks as expected
    Given I enter and submit my new password "N3wPa55w0rd!"
    And the page title is prefixed with "You’ve changed your password"
    And the page looks as expected

  Scenario Outline: New password is rejected
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    And I enter and submit my password "Pa55w0rd!"
    Then the page title is prefixed with "Enter your new password"
    Given I enter and submit my new password "<new password>" and re-typed password "<re-typed password>"
    Then I am shown the error "<error>"

  Examples:
    | new password | re-typed password | error                                                                                 |
    |              |                   | Enter your new password                                                               |
    | password     | password          | Your password must be at least 8 characters long and must include letters and numbers |
    | 12345678     | 12345678          | Your password must be at least 8 characters long and must include letters and numbers |
    | pa55         | pa55              | Your password must be at least 8 characters long and must include letters and numbers |
    | N3wPa55w0rd! | NewPa55w0rd!      | Enter the same password in both fields                                                |

  Scenario: Access to change password while not logged is not possible
    Given I go to the "Change password" page
    Then I am on the sign in page

  Scenario: Access change password page by skipping password page is not possible
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    When I go to the "Change password" page
    Then the page title is prefixed with "Your services"

  Scenario: Access password update confirmation page by skipping password page is not possible
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    When I go to the "Password update confirmation" page
    Then the page title is prefixed with "Your services"

  Scenario: Access password update confirmation page by skipping password change page is not possible
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    And I enter and submit my password "Pa55w0rd!"
    When I go to the "Password update confirmation" page
    Then the page title is prefixed with "Your services"

  Scenario: Cancel back to Sign in details before entering current password
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    Then the page title is prefixed with "Enter your current password"
    Given I click the "Cancel and go back" link
    Then the page title is prefixed with "Sign in details"

  Scenario: Cancel back to Sign in details after entering current password
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Manage your sign in details" link
    And I click the "Change password" link
    And I enter and submit my password "Pa55w0rd!"
    Then the page title is prefixed with "Enter your new password"
    Given I click the "Cancel and go back" link
    Then the page title is prefixed with "Sign in details"

  Scenario: Cancel back to paginated Activity history before entering current password
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Activity history" page
    And I click the "Page 3" link
    And I click the "change your password" link
    Then the page title is prefixed with "Enter your current password"
    Given I click the "Cancel and go back" link
    Then the page title is prefixed with "Activity history - Page 3"

  Scenario: Cancel back to paginated Activity history after entering current password
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Activity history" page
    And I click the "Page 3" link
    And I click the "change your password" link
    And I enter and submit my password "Pa55w0rd!"
    Then the page title is prefixed with "Enter your new password"
    Given I click the "Cancel and go back" link
    Then the page title is prefixed with "Activity history - Page 3"
