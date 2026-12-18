Feature: Sign out

  @failMobile
  Scenario: A user signs out
    Given I go to the "Root" page
    And I sign in as the "default" user
    When I click the "Sign out" button
    Then the page title is prefixed with "You have signed out"
    And the page meets our accessibility standards
    And the page looks as expected
    And I am shown a "go to the GOV.UK homepage" link with the href "https://www.gov.uk/"

  @noJs
  Scenario: A user signs out whithout JavaScript
    Given I go to the "Root" page
    And I sign in as the "default" user
    When I click the "Sign out" button
    Then the page title is prefixed with "You have signed out"

  Scenario Outline: A user signs out from the "<page>" page and cannot go back to it
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I go to the "<page>" page
    When I click the "Sign out" button
    Then the page title is prefixed with "You have signed out"
    Given  I go to the "<page>" page
    When the page has finished loading
    Then I am on the sign in page

  Examples:
    | page              |
    | Your services     |
    | Security          |
    | Activity history  |
    | Sign in details   |

  Scenario: A user that signs out cannot navigate back
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I click the "Sign out" button
    When I navigate back
    #And the page has finished loading
    Then I am on the sign in page

  Scenario: A user that signs out can sign in again
    Given I go to the "Root" page
    And I sign in as the "default" user
    And I click the "Sign out" button
    When I click the "sign in to your GOV.UK One Login" link
    Then I am on the sign in page
    Given I sign in as the "default" user
    Then the page title is prefixed with "Your services"

  Scenario: A user that signs out and a different one can sign in
    Given I go to the "Root" page
    When I sign in as the "default" user
    Then the page contains the text "default@example.org"
    Given I click the "Sign out" button
    When I click the "sign in to your GOV.UK One Login" link
    And I sign in as the "onePasskey" user
    Then the page contains the text "onePasskey@example.org"
    And the page does not contain the text "default@example.org"

  Scenario: A user that signs out is also signed out on other tabs
    Given I go to the "Root" page
    And I sign in as the "default" user
    When I open the "Your services" page in a second tab
    Then the second tab page title is prefixed with "Your services"
    Given I click the "Sign out" button
    When I open the "Your services" page in a second tab
    Then the second tab shows the sign in page
