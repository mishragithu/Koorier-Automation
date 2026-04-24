# Driver Delivery Flow

A driver can deliver parcels with the following outcomes:

#### 1. Successful Delivery

The parcel is delivered successfully without issues.

#### 2. Unsuccessful Delivery

When delivery is unsuccessful, it is classified into two categories:

| **Status**        | **Meaning**                 |
| ----------------- | --------------------------- |
| **Nullifier**     | Caused by koorier's mistake |
| **Non-Nullifier** | Caused by consignee mistake |

---

## Successful Delivery Statuses

| **Status Code**             | **Description**             |
| --------------------------- | --------------------------- |
| PARCEL_DEL_SUCC_SD          | Safe Dropped                |
| PARCEL_DEL_SUCC_SD_SIDE     | Safe Dropped at Side Door   |
| PARCEL_DEL_SUCC_SD_REAR     | Safe Dropped at Rear Door   |
| PARCEL_DEL_SUCC_SD_LOCKER   | Safe Dropped in Locker'     |
| PARCEL_DEL_SUCC_CSGNE       | Signed by Consignee         |
| PARCEL_DEL_SUCC_CSGNE_ADULT | Signed by Consignee (Adult) |
| PARCEL_DEL_SUCC_CSGNE_TP    | Signed by Third Party       |
| PARCEL_DEL_SUCC_CSGNE_SEC   | Signed by Security          |
| PARCEL_DEL_SUCC_CSGNE_CRG   | Signed by Concierge         |
| PARCEL_DEL_SUCC_CSGNE_REC   | Signed by Receptionist      |

## Unsuccessful Delivery Statuses

#### Nullifier (Koorier's Mistake)

| **Status Code**            | **Description**                                           |
| -------------------------- | --------------------------------------------------------- |
| PARCEL_DEL_UNSC_ACC_BLCK   | Could Not Access - Blocked Entrance                       |
| PARCEL_DEL_UNSC_ACC_CODE   | Could Not Access - Missing Buzzer or Call Box Information |
| PARCEL_DEL_UNSC_ACC_ENVMT  | Could Not Access - Unsafe Environmental Conditions        |
| PARCEL_DEL_UNSC_ACC_OTHER  | Could Not Access - Other                                  |
| PARCEL_DEL_UNSC_ACC_PRK    | Could Not Access - Parking Unavailable                    |
| PARCEL_DEL_UNSC_ACC_UNSAFE | Could Not Access - Unsafe Road Conditions                 |
| PARCEL_DEL_UNSC_ATT_CANCEL | Could Not Attempt - Route Cancelled                       |
| PARCEL_DEL_UNSC_ATT_ENVMT  | Could Not Attempt - Poor Weather Conditions               |
| PARCEL_DEL_UNSC_ATT_TIME   | Could Not Attempt - Route Service Time Expired            |
| PARCEL_DEL_UNSC_LOC_ADDRS  | Could Not Locate - Bad Address Information                |
| PARCEL_DEL_UNSC_LOC_ENTR   | Could Not Locate - Could Not Find Entrance                |
| PARCEL_DEL_UNSC_LOC_ID     | Could Not Locate - Missing Unit/Apt/Suite Details         |
| PARCEL_DEL_UNSC_LOC_NAV    | Could Not Locate - Bad Navigation Instructions            |
| PARCEL_DEL_UNSC_LOC_OTHER  | Could Not Locate - Other                                  |

#### Non-Nullifier (Consignee Mistake)

| **Status Code**                   | **Description**                                                               |
| --------------------------------- | ----------------------------------------------------------------------------- |
| PARCEL_DEL_UNSC_SD_VL             | Safe Drop - Vulnerable Location                                               |
| PARCEL_DEL_UNSC_SD_OTHER          | Safe Drop - Other                                                             |
| PARCEL_DEL_UNSC_REJ_RSC_SIG       | Rejected - Receptionist/Security/Concierge Refused Signature                  |
| PARCEL_DEL_UNSC_REJ_RSC_PARCEL    | Rejected - Receptionist/Security/Concierge Refused Parcel                     |
| PARCEL_DEL_UNSC_REJ_RSC_ID        | Rejected - Receptionist/Security/Concierge Cannot Find Unit/Apt/Suite Details |
| PARCEL_DEL_UNSC_REJ_RSC_ADDRS     | Rejected - Receptionist/Security/Concierge Cannot Confirm Customer Details    |
| PARCEL_DEL_UNSC_REJ_RSC_OTHER     | Rejected - Receptionist/Security/Concierge Other                              |
| PARCEL_DEL_UNSC_REJ_TP_SIG        | Rejected - Third Party Refused Signature                                      |
| PARCEL_DEL_UNSC_REJ_TP_PARCEL     | Rejected - Third Party Refused Parcel                                         |
| PARCEL_DEL_UNSC_REJ_TP_DAMAGED    | Rejected - Third Party Declared Parcel Damage                                 |
| PARCEL_DEL_UNSC_REJ_TP_OTHER      | Rejected - Third Party Other                                                  |
| PARCEL_DEL_UNSC_REJ_CSGNE_ADULT   | Rejected - Consignee Adult Signature Required                                 |
| PARCEL_DEL_UNSC_REJ_CSGNE_DAMAGED | Rejected - Consignee Declared Parcel Damage                                   |
| PARCEL_DEL_UNSC_REJ_CSGNE_OTHER   | Rejected - Consignee Refused Parcel                                           |

---

### Feature File :

<font size="4">
@driver_mock_flow<br>   
Scenario: Driver completes the following route <br>  
Given The Koorier website is open      <br>
When The user logs in with valid credentials      <br>
Then the driver completes the following route<br>
</font>

```gherkin
| Route Id        | COMPLETE_ROUTE                  |
| Delivery Status | NULLIFIER_UNSUCCESSFUL_STATUSES |
```

**Explanation:**

- In the above feature file, we are delivering packages using a _Nullifier_ status.
- In our code, all statuses are saved within an object. If we change the name of the object in the _Delivery Status_ field to the correct status name, the packages will be delivered according to that status.

# Returns Terminal

After the driver delivers the parcels with unsuccessful statuses we can see that parcels in returns terminal

- Reclaim Assets
  - Totes
  - Parcels
- Update status of reclaimed parcels with appropriate returns terminal status
- We can also do transition from one returns terminal status to another appropriate returns terminal status

## Scenarios

### Update status of reclaimed parcels with appropriate returns terminal status

Returns Terminal Status

| Status Type                           | Status Descriptions                                                                                |
| ------------------------------------- | -------------------------------------------------------------------------------------------------- |
| RTS_STATUS                            | - Staged For RTS -> Maximum service attempts reached                                               |
|                                       | - Staged For RTS -> Canceled per client request                                                    |
|                                       | - Staged For RTS -> Canceled per customer request                                                  |
| INVALID_DELIVERY_ATTEMPT              | - Invalid Delivery Attempt                                                                         |
| PARCEL_UNDER_INVESTIGATION            | - Parcel Under Investigation                                                                       |
| ORDER_ASSIGNED_FOR_FDD                | - Order assigned Future Delivery Date                                                              |
| ELIGIBLE_FOR_REBATCHING               | - Parcel eligible for re-batching                                                                  |
| RETURNED_TO_CENTER                    | - Returned to Sender                                                                               |
| NULLIFIER_DELIVERY_ATTEMPT_STATUS     | - Returns Terminal - Could Not Attempt - Missort                                                   |
|                                       | - Returns Terminal - Could Not Locate - Missing Unit/Apt/Suite Details                             |
|                                       | - Returns Terminal - Could Not Locate - Could Not Find Entrance                                    |
|                                       | - Returns Terminal - Could Not Locate - Bad Navigation Instructions                                |
|                                       | - Returns Terminal - Could Not Locate - Other                                                      |
|                                       | - Returns Terminal - Could Not Locate - Bad Address Information                                    |
|                                       | - Returns Terminal - Could Not Access - Blocked Entrance                                           |
|                                       | - Returns Terminal - Could Not Access - Missing Buzzer or Call Box Information                     |
|                                       | - Returns Terminal - Could Not Access - Parking Unavailable                                        |
|                                       | - Returns Terminal - Could Not Access - Unsafe Road Conditions                                     |
|                                       | - Returns Terminal - Could Not Access - Unsafe Environmental Conditions                            |
|                                       | - Returns Terminal - Could Not Attempt - Poor Weather Conditions                                   |
|                                       | - Returns Terminal - Could Not Attempt - Route Service Time Expired                                |
|                                       | - Returns Terminal - Could Not Attempt - Route Cancelled                                           |
|                                       | - Returns Terminal - Could Not Access - Other                                                      |
| NON_NULLIFIER_DELIVERY_ATTEMPT_STATUS | - Returns Terminal - Rejected - Receptionist/Security/Concierge Refused Signature                  |
|                                       | - Returns Terminal - Rejected - Receptionist/Security/Concierge Cannot Find Unit/Apt/Suite Details |
|                                       | - Returns Terminal - Rejected - Receptionist/Security/Concierge Cannot Confirm Customer Details    |
|                                       | - Returns Terminal - Rejected - Receptionist/Security/Concierge Other                              |
|                                       | - Returns Terminal - Rejected - Third Party Refused Signature                                      |
|                                       | - Returns Terminal - Rejected - Third Party Refused Parcel                                         |
|                                       | - Returns Terminal - Rejected - Third Party Declared Parcel Damage                                 |
|                                       | - Returns Terminal - Rejected - Third Party Other                                                  |
|                                       | - Returns Terminal - Rejected - Consignee Adult Signature Required                                 |
|                                       | - Returns Terminal - Rejected - Consignee Declared Parcel Damage                                   |
|                                       | - Returns Terminal - Rejected - Consignee Refused Parcel                                           |
|                                       | - Returns Terminal - Safe Drop - Vulnerable Location                                               |
|                                       | - Returns Terminal - Safe Drop - High Theft Probability                                            |
|                                       | - Returns Terminal - Safe Drop - Other                                                             |

Feature File Steps :

```gherkin
  @returns_terminal

  Scenario: Reclaim assets of driver after return and update the return status

    Given The Koorier website is open

    When The user logs in with valid credentials

    Then The user navigates to the returns terminal widget

    And verify the following details of completed route

    | Route             | GTA_BRAMPTON_ID |
    | Total Totes       |               1 |
    | Reclaimed Totes   |               0 |
    | Missing Orders    |               0 |
    | Unscanned Parcels |              10 |
    | Scanned Parcels   |               0 |
    | Returned Parcels  |              10 |

    Then The user reclaim the assets of following route completed

    | Route Id | GTA_BRAMPTON_ID         |
    | Totes    | GTA_BRAMPTON_ID_TOTES   |
    | Parcels  | GTA_BRAMPTON_ID_PARCELS |

    And Verify the following tote details

    | Route Id    | GTA_BRAMPTON_ID       |
    | Tote        | GTA_BRAMPTON_ID_TOTES |
    | Tote Status | NOT_ASSIGNED          |

    Then Verify the following parcels details

    | Parcels                    | GTA_BRAMPTON_ID_PARCELS |
    | Parcel Status              | SCANNED_PARCEL_STATUS   |
    | Number Of Delivery Attempt |                       0 |

    And The user updates the return status of following parcels

    | Route Id   | GTA_BRAMPTON_ID         |
    | Parcels    | GTA_BRAMPTON_ID_PARCELS |
    | RTS Status | RTS_STATUS              |
    | IDA Status | IDA_STATUS_1            |

    Then Verify the following parcels details

    | Parcels                    | GTA_BRAMPTON_ID_PARCELS |
    | Parcel Status              | RTS_STATUS              |
    | Number Of Delivery Attempt |                       0 |

    And verify the following details of completed route

    | Route             | GTA_BRAMPTON_ID |
    | Total Totes       |               1 |
    | Reclaimed Totes   |               1 |
    | Missing Orders    |               0 |
    | Unscanned Parcels |               0 |
    | Scanned Parcels   |              10 |
    | Returned Parcels  |              10 |
```

**Explanation:**

- In the above feature file, we are verifying functionality of returns terminal.
- Steps :

  - Reclaim Assets
  - Verify Status of Reclaimed Assets

    - Totes -> NOT_ASSIGNED
    - Parcels -> PARCEL_RTDT

  - Then we update the parcels status with any of the parcels with any appropriate returns terminal status
  - In below code snippet, if we change the name of the object in the _Parcel Status_ field to the correct status name, the packages will be updated by that status

  ```gherkin
  And The user updates the return status of following parcels
    | Route Id   | GTA_BRAMPTON_ID         |
    | Parcels    | GTA_BRAMPTON_ID_PARCELS |
    | RTS Status | RTS_STATUS              |
    | IDA Status | IDA_STATUS_1            |
  ```

### Transition from one returns terminal status to another appropriate returns terminal status

| Status                     | Possible Next Status                               |
| -------------------------- | -------------------------------------------------- |
| RTS_STATUS                 | Returned to Sender                                 |
|                            | Parcel eligible for re-batching                    |
| ORDER_ASSIGNED_FOR_FDD     | Parcel eligible for re-batching                    |
|                            | Parcel Under Investigation                         |
| PARCEL_UNDER_INVESTIGATION | Invalid Delivery Attempt                           |
|                            | Staged For RTS -> Maximum service attempts reached |
|                            | Staged For RTS -> Canceled per client request      |
|                            | Staged For RTS -> Canceled per customer request    |
|                            | Parcel eligible for re-batching                    |
|                            | Order assigned Future Delivery Date                |
| INVALID_DELIVERY_ATTEMPT   | Staged For RTS -> Maximum service attempts reached |
|                            | Staged For RTS -> Canceled per client request      |
|                            | Staged For RTS -> Canceled per customer request    |
|                            | Parcel eligible for re-batching                    |
|                            | Order assigned Future Delivery Date                |
|                            | Parcel Under Investigation                         |

- To do the transition on returns terminal status to possible returns terminal status we just repeat the following code snippet and add verification step after that

```gherkin
  And The user updates the return status of following parcels
    | Route Id   | GTA_BRAMPTON_ID         |
    | Parcels    | GTA_BRAMPTON_ID_PARCELS |
    | RTS Status | RTS_STATUS              |
    | IDA Status | IDA_STATUS_1            |
```

---

## Verification Included

1. Verify Parcel Status
   - After scan
   - After Updating Parcel Status on Returns Terminal
2. Verify Reclaim Assets Status
   - Totes
   - Parcels
3. Number Of Delivery Attempt
4. Route Details
5. Number of Total Totes
6. Number of Reclaimed Totes
7. Number of Missing Orders
8. Number of Unscanned Parcels
9. Number of Scanned Parcels
10. Number of Returned Parcels

---
### Function : getAssetsToReclaim 
getAssetsToReclaim function retrieves the number of unscanned totes and parcels for a given route ID and stores these values in a shared context object for later use. It interacts with a UI table to locate and expand the relevant row corresponding to the route ID and extract the required data.
### Parameters:
1. routeId:
A string representing the unique identifier for a specific delivery route.
Used to filter the table and find the row corresponding to this route.
2. totesKey:
A string key used to store the retrieved unscanned totes count in the shared context.
3. parcelKey:
A string key used to store the retrieved unscanned parcels count in the shared context.

### Function :reclaimAssets 
function automates the process of reclaiming assets specified as a comma-separated string. It performs the following tasks: parsing the input, iterating through each asset, searching for it using a filter, and marking it as reclaimed.
### Parameters:
1. assets:
A comma-separated string of asset identifiers (e.g., tracking IDs).
Specifies the assets to be reclaimed.

### Function :
The selectParcels function selects a parcel by locating its corresponding checkbox in a table row that matches a given tracking number. It is designed to find the row containing the tracking number and interact with the checkbox within that row.
### Parameters:
1. page:
Represents the Playwright Page object.
Provides the context to perform actions like locating elements and interacting with the webpage.
2. rows:
A Playwright Locator representing the collection of rows in the table.
Used to filter and find the row that matches the provided tracking number.
3. trackingNumber:
A string containing the tracking number to be matched within the rows.
It identifies the specific parcel to select.

### Function : updateParcelStatus
 The updateParcelStatus function updates the status of multiple parcels in a table by selecting their respective rows, choosing appropriate statuses from dropdown menus, and performing form submissions. It supports specific workflows for different return statuses and includes logic for additional inputs like delivery attempt status or future delivery dates.
### Parameters:
1. parcels:
Array of tracking numbers for the parcels to update.
Each tracking number corresponds to a specific row in the table.
2. returnStatus:
Array of return status options to apply.
The function cycles through these statuses for the parcels.
3. idaStatus:
Array of delivery attempt statuses, used when the return status is "Invalid Delivery Attempt".
The function cycles through these statuses as needed.
4. noOfParcelsToUpdate (Optional):
Specifies the number of parcels to update.
If provided, the function processes only the specified number of parcels from the input array.

### Function: searchAndExpandRow(routeId)
What does the function do?
This function searches for a specific route in a table using the provided routeId, applies the filter, and expands the first row's accordion (if it is not already expanded).
### Parameter:
1. routeId: This is the identifier of the route that the function searches for in the table. It is used to filter and locate the relevant row in the table.