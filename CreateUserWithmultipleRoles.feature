Feature: Create and Manage logIn and log out users with multiple roles on the Koorier website

  @login_supervisor
  Scenario: Supervisor user actions
    Given The Koorier website is open
    When "ADMIN" logs in with valid credentials
    And The user creates the user with role "supervisor", if not already created
      | Role       | First Name      | Last Name       | Login Name            | Password      |
      | supervisor | automationSuper | automationSuper | automation.supervisor | Password@1234 |
    And The user navigates to the user Management widget
    Then The user will verify the filter for following, on "user" widget
      | Role       | First Name      | Last Name       | Login Name            | Password      |
      | supervisor | automationSuper | automationSuper | automation.supervisor | Password@1234 |
    Then The previously logged-in user will be log out
    And "SUPERVISOR" logs in with valid credentials
    And Verify that the supervisor is able to edit the parcel on the parcel widget
      | Parcels | SUPERVISOR_PARCEL |
    And The previously logged-in user will be log out

  @login_client
  Scenario: Client user actions
    Given The Koorier website is open
    When "ADMIN" logs in with valid credentials
    Then The user creates the user with role "client", if not already created
      | Role   | First Name | Last Name | Login Name        | Password      |
      | client | Automation | Client    | automation.client | Password@1234 |
    And The user navigates to the user Management widget
    Then The user will verify the filter for following, on "user" widget
      | Role   | First Name | Last Name | Login Name        | Password      |
      | client | Automation | Client    | automation.client | Password@1234 |
    And The previously logged-in user will be log out
    When "CLIENT" logs in with valid credentials
    And The previously logged-in user will be log out

  @login_csr
  Scenario: CSR user actions
    Given The Koorier website is open
    When "ADMIN" logs in with valid credentials
    Then The user creates the user with role "csr", if not already created
      | Role | First Name    | Last Name     | Login Name     | Password      |
      | csr  | automationCSR | automationCSR | automation.csr | Password@1234 |
    And The user navigates to the user Management widget
    Then The user will verify the filter for following, on "user" widget
      | Role | First Name    | Last Name     | Login Name     | Password      |
      | csr  | automationCSR | automationCSR | automation.csr | Password@1234 |
    And The previously logged-in user will be log out
    When "CSR" logs in with valid credentials
