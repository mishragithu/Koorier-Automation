Feature: Driver App Flow Management

  @deliver_packages_with_random_statuses
  Scenario: End-to-end flow for Driver App
    Given The Koorier website is open
    When The user logs in with valid credentials
    # When the driver performs punch-in
    Then the driver scans the route
    And the route status should change to "Route_Scanned"
    And verify the status of assigned_Route_Status changes to "Route_Scanned" in roster widget
    When the driver scans the tote
    Then the tote status should change to "SCANNED"
    When the driver scans the route again to load the route
    Then the route status should change to "Route_Loaded"
    And verify the status of assigned_Route_Status changes to "Route_Loaded" in roster widget
    When the route is loaded by the driver, then the driver starts the route
    Then the route status should change to "Route_Started"
    And verify the status of assigned_Route_Status changes to "Route_Started" in roster widget
    When the driver delivers all the packages with delivery statuses "deliverWithRandomStatuses"
    Then the driver completes the route
    Then the route status should change to "Route_Complete"
    And verify the status of assigned_Route_Status changes to "Route_Complete" in roster widget

  @deliver_packages_with_constant_statuses
  Scenario: End-to-end flow for Driver App
    Given The Koorier website is open
    When The user logs in with valid credentials
    # When the driver performs punch-in
    And the driver scans the route
    And the route status should change to "Route_Scanned"
    And verify the status of assigned_Route_Status changes to "Route_Scanned" in roster widget
    When the driver scans the tote
    Then the tote status should change to "SCANNED"
    When the driver scans the route again to load the route
    Then the route status should change to "Route_Loaded"
    And verify the status of assigned_Route_Status changes to "Route_Loaded" in roster widget
    When the route is loaded by the driver, then the driver starts the route
    Then the route status should change to "Route_Started"
    And verify the status of assigned_Route_Status changes to "Route_Started" in roster widget
    When the driver delivers all the packages with delivery statuses "deliverWithConstantStatuses"
    Then the driver completes the route
    Then the route status should change to "Route_Complete"
    And verify the status of assigned_Route_Status changes to "Route_Complete" in roster widget

  @driver_mock_flow
  Scenario: Reclaim assets of driver after return and update the return status
    Given The Koorier website is open
    When The user logs in with valid credentials
    Then the driver completes the following route
      | Route Id        | COMPLETE_ROUTE                  |
      | Delivery Status | NULLIFIER_UNSUCCESSFUL_STATUSES |
