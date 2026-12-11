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
        Given I enter and submit my password "f4kePa55wo2d?!"
        Then the page meets our accessibility standards
        And the page title is prefixed with "Are you sure you want to delete your GOV.UK One Login?"
        And I am shown a "Cancel and go back" link with the href "/security"
        And the page looks as expected
        Given I click the "Delete your GOV.UK One Login" button
        Then the page meets our accessibility standards
        And the page title is prefixed with "You’ve deleted your GOV.UK One Login"
        And I am shown a "Go to the GOV.UK homepage" link with the href "https://www.gov.uk"
        And the page looks as expected
