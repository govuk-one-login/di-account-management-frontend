Feature: Delete account

  @failMobile
  Scenario: Delete account from Security
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    Then the page title is prefixed with "Security"
    Given I click the "Delete your GOV.UK One Login" link
    Then the page meets our accessibility standards
    And the page title is prefixed with "Enter your password"
    And I am shown a "Back" link with the href "/security"
    And I am shown a "Cancel and go back" link with the href "/security"
    And the page looks as expected
    Given I enter and submit my password "f4kePa55wo2d?!"
    Then the page meets our accessibility standards
    And the page looks as expected
    And the page title is prefixed with "Are you sure you want to delete your GOV.UK One Login?"
    And I am shown a "Cancel and go back" link with the href "/security"
    Given I click the "Delete your GOV.UK One Login" button
    Then the page meets our accessibility standards
    And the page title is prefixed with "You’ve deleted your GOV.UK One Login"
    And I am shown a "Go to the GOV.UK homepage" link with the href "https://www.gov.uk"
    And the page looks as expected

  @noJs
  Scenario: Delete account from Security with JavaScript disabled
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    Then the page title is prefixed with "Security"
    Given I click the "Delete your GOV.UK One Login" link
    And the page title is prefixed with "Enter your password"
    And I am shown a "Back" link with the href "/security"
    And I am shown a "Cancel and go back" link with the href "/security"
    Given I enter and submit my password "f4kePa55wo2d?!"
    And the page title is prefixed with "Are you sure you want to delete your GOV.UK One Login?"
    And I am shown a "Cancel and go back" link with the href "/security"
    Given I click the "Delete your GOV.UK One Login" button
    And the page title is prefixed with "You’ve deleted your GOV.UK One Login"
    And I am shown a "Go to the GOV.UK homepage" link with the href "https://www.gov.uk"

  Scenario: Delete account prevents from accessing account information
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Delete your GOV.UK One Login" link
    And I enter and submit my password "f4kePa55wo2d?!"
    And I click the "Delete your GOV.UK One Login" button
    And I go to the "Security" page
    And the page has finished loading
    Then I am on the sign in page

  Scenario: Delete account prevents from navigating back to account information
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Delete your GOV.UK One Login" link
    And I enter and submit my password "f4kePa55wo2d?!"
    And I click the "Delete your GOV.UK One Login" button
    And I navigate back
    Then I am on the sign in page

  Scenario: Cancel deleting GOV.UK One Login account before password
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Delete your GOV.UK One Login" link
    And I click the "Cancel and go back" link
    Then the page title is prefixed with "Security"

  Scenario: Cancel deleting GOV.UK One Login account after password
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Delete your GOV.UK One Login" link
    And I enter and submit my password "Pa55w0rd!"
    Then the page title is prefixed with "Are you sure you want to delete your GOV.UK One Login?"
    Given I click the "Cancel and go back" link
    Then the page title is prefixed with "Security"

  Scenario: Access to delete account while not logged is not possible
    Given I go to the "Delete account" page
    Then I am on the sign in page

  Scenario: Delete account bypassing the delete account page is not possible
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Delete account" page
    Then the page title is prefixed with "Your services"

  Scenario: Delete account bypassing the password page is not possible
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Delete your GOV.UK One Login" link
    And I go to the "Delete account" page
    Then the page title is prefixed with "Your services"

  Scenario: Delete GOV.UK One Login account without providing a password is not possible
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "Security" page
    And I click the "Delete your GOV.UK One Login" link
    Then the page title is prefixed with "Enter your password"
    Given I click the "Continue" button
    Then the page title is prefixed with "Error - Enter your password"
    And the page has finished loading
    And the page looks as expected
