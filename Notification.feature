Feature: Feature: Notification System for Different Roles
Description: This feature allows users to create, update special instruction, internal comments of order.Which will trigger a notification, so that other reporting users should get notified. 

  @create_route
  Scenario: Create a route and assign driver to it
    Given The Koorier website is open
    When "ADMIN" logs in with valid credentials
    And The user navigates to the batches widget
    Then the user creates a batch through the UI with the following details
      | Batch Id           | GTA_BRAMPTON_ID  |
      | Route Start Time   |      0, 0, 30, 0 |
      | Business Name      | AutomationClient |
      | FSA Zone           | GTA - Brampton   |
      | Dc                 | Missisagua       |
      | Status             |                  |
      | Capacity           |               10 |
      | Max Stops          |                  |
      | Route Time         |                  |
      | SLA                |                  |
      | High priority      |                  |
      | High Value Item    |                  |
      | Sequencing version | V2               |
    And the user waits till the batches are created
    Then the user fetch the created batch details
      | Batch Id  | GTA_BRAMPTON_ID |
      | createdBy | ADMIN           |
      | widget    | ACCEPT_BATCH    |
    Then The user accepts the following batch
      | Batch Id | GTA_BRAMPTON_ID |
    When The user finalize the following batch
      | Batch Id | GTA_BRAMPTON_ID |
    When the user assign the driver to a given route
      | Route Id    | GTA_BRAMPTON_ID |
      | Driver Name | pratham chalak  |
    Then The user navigates to the induction widget
    And I scan 5 parcels from route
      | Route Id | GTA_BRAMPTON_ID |
    Then I short the following route
      | Route Id | GTA_BRAMPTON_ID |
    When the driver performs punch-in, which assigned to following route
      | Route Id | GTA_BRAMPTON_ID |
    Then the driver scans the route
    And the route status should change to "Route_Scanned"
    When the driver scans the tote
    Then the tote status should change to "SCANNED"
    When the driver scans the route again to load the route
    Then the route status should change to "Route_Loaded"
    When the route is loaded by the driver, then the driver starts the route
    Then the route status should change to "Route_Started"

  @duty_assigned_notification
  Scenario: Driver should get notification for duty assigned
    Given The route with route ID has driver assigned
      | Route Id    | GTA_BRAMPTON_ID |
      | Driver Name | pratham chalak  |
    Then subscribe users should get notificaion
      | Type            | one-to-one           |
      | Title           | New Route Assignment |
      | driverLoginName | pratham.chalak       |

  @csr_updates_special_instruction
  Scenario: CSR updates special instruction and notifications
    Given The Koorier website is open
    And "CSR" logs in with valid credentials
    When The user navigates to the parcel widget
    When A parcel is in a route with ID
      | Route Id | GTA_BRAMPTON_ID |
    Then The driver assigned to the route is "pratham"
    And A user updates a parcel
      | Comment   | Handle with care    |
      | User Role | CSR                 |
      | Entity    | Special Instruction |
    Then subscribe users should get notificaion
      | Type  | one-to-one                           |
      | Title | Special Instruction Update           |
      | Topic | dc-Missisagua-tenant-koorier-package |

  @csr_updates_internal_comment
  Scenario: CSR updates internal comment and notifications
    Given The Koorier website is open
    And "CSR" logs in with valid credentials
    When The user navigates to the parcel widget
    When A parcel is in a route with ID
      | Route Id | GTA_BRAMPTON_ID |
    And A user updates a parcel
      | Comment   | This parcel have SLA |
      | User Role | CSR                  |
      | Entity    | Internal Comment     |
    Then subscribe users should get notificaion
      | Topic | dc-Missisagua-tenant-koorier-package |
      | Title | Internal Comment Update              |

  @supervisor_updates_special_instruction
  Scenario: Supervisor updates special instruction and notifications
    Given The Koorier website is open
    And "SUPERVISOR" logs in with valid credentials
    When A parcel is in a route with ID
      | Route Id | GTA_BRAMPTON_ID |
    Then The driver assigned to the route is "pratham"
    And A user updates a parcel
      | Comment   | This parcel needs to be return |
      | User Role | SUPERVISOR                     |
      | Entity    | Special Instruction            |
    Then subscribe users should get notificaion
      | Type  | one-to-one                           |
      | Title | Special Instruction Update           |
      | Topic | dc-Missisagua-tenant-koorier-package |

  @supervisor_updates_internal_comments
  Scenario: Supervisor updates internal comment and notifications
    Given The Koorier website is open
    And "SUPERVISOR" logs in with valid credentials
    When A parcel is in a route with ID
      | Route Id | GTA_BRAMPTON_ID |
    And A user updates a parcel
      | Comment   | Parcel have SLA  |
      | User Role | SUPERVISOR       |
      | Entity    | Internal Comment |
    Then subscribe users should get notificaion
      | Topic | dc-Missisagua-tenant-koorier-package |
      | Title | Internal Comment Update              |

  @driver_updates_order_missing
  Scenario: Driver updates order as missing and notifications
    Given A parcel is in a route with ID
      | Route Id | GTA_BRAMPTON_ID |
    And The driver assigned to the route is "pratham"
    Then driver mark a parcel as "PACKAGE_MISSING"
    Then subscribe users should get notificaion
      | Topic | dc-Missisagua-tenant-koorier-package |
      | Title | Package Missing                      |

  @driver_updates_order_damaged
  Scenario: Driver updates order as dmaged and notifications
    Given A parcel is in a route with ID
      | Route Id | GTA_BRAMPTON_ID |
    And The driver assigned to the route is "pratham"
    Then driver mark a parcel as "DAMAGED"
    Then subscribe users should get notificaion
      | Topic | dc-Missisagua-tenant-koorier-package |
      | Title | Package Damaged                      |

  @driver_sends_SOS_Notification
  Scenario: driver send SOS request notification to the supervisor
    Given The route with route ID has driver assigned
      | Route Id    | GTA_BRAMPTON_ID |
      | Driver Name | pratham         |
    Then Driver sends SOS notification for route ID
      | Route Id | GTA_BRAMPTON_ID |
    Then subscribe users should get notificaion
      | Topic | dc-Missisagua-tenant-koorier-package |
      | Title | Route Marked as SOS                  |

  @supervisor_route_SOS_update
  Scenario: Supervisor approves SOS notification
    Given The route with route ID has driver assigned
      | Route Id    | GTA_BRAMPTON_ID |
      | Driver Name | pratham         |
    Then Supervisor approves SOS notification for route ID
      | Route Id | GTA_BRAMPTON_ID                    |
      | Topic    | dc-Missisagua-tenant-koorier-route |
      | Title    | Route Marked as SOS                |
    Then subscribe users should get notificaion
      | One to One | Driver      |
      | Title      | SOS Request |

  @supervisor_general_notification
  Scenario: Send general notification
    Given The Koorier website is open
    And "SUPERVISOR" logs in with valid credentials
    And Supervisor send a general notification
    Then subscribe users should get notificaion
      | Topic | dc-Missisagua-tenant-koorier-general |
      | Title | General Notification                 |
