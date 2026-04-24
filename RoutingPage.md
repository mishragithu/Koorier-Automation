## Function : rejectARoute
 The rejectARoute function is designed to facilitate the rejection of route based on a specified route ID. When a route is rejected, route will convert into batch and status of batch will again convert into "Batch_System_Created"
## Parameters for rejectBatch
1. RouteId (string)
Description: This parameter specifies the ID of the route that we want to reject.
Example: "123"
This example will reject the route with the ID 123.

## Function : filterPackagesOfRoute
 The filterPackagesOfRoute function is designed to facilitate filter the parcels from single route based on a specified route ID.This Function Also verify the status of parcels before scan internally
## Parameters for filterPackagesOfRoute
1. routeId (string)
Description: This parameter specifies the ID of the route from which we have to filter the parcels.
Example: "123"
This example will filter all the parcels from route having ID 123.
2. parcelStatus: (string[])
Description: This parameter specifies the status of the parcels which need to verify before scan the parcels.
Example: ["Tote_Assigned]
This example will verify that parcels of route having status provided in the parameter.

## Function : scanParcelsFromRoute
 The scanParcelsFromRoute function is designed to facilitate scan some of the parcels from route based on a specified route ID.
## Parameters for scanParcelsFromRoute
1. routeId (string)
Description: This parameter specifies the ID of the route from which we have to scan the parcels.
Example: "123"
This example will scan all the parcels from route having ID 123.
2. parcelStatus: (string[])
Description: This parameter specifies the status of the parcels which need to verify before scan the parcels.
Example: ["Tote_Assigned]
This example will verify that parcels of route having status provided in the parameter.

## Function : scanAllPackagesFromRoute
 The scanAllPackagesFromRoute function is designed to facilitate scan all the parcels from route based on a specified route ID.
## Parameters for scanAllPackagesFromRoute
1. routeId (string)
Description: This parameter specifies the ID of the route from which we have to scan the parcels.
Example: "123"
This example will scan all the parcels from route having ID 123.
2. parcelStatus: (string[])
Description: This parameter specifies the status of the parcels which need to verify before scan the parcels.
Example: ["Tote_Assigned]
This example will verify that parcels of route having status provided in the parameter.

## Function : shortPackageFromRoute
 The shortPackageFromRoute function is designed to facilitate the short route based on a specified route ID. When a batch is short then all the parcels which are not scanned will short from route
## Parameters for shortPackageFromRoute
1. routeId (string)
Description: This parameter specifies the ID of the route that you want to short.
Example: "123"
This example will short the route with the ID 123.

## Function : verifyRoute
 The verifyRoute function is designed to verify the details of a route based on the provided parameters. It checks whether the routeId, routeSize, fsaZone, routeStatus, parcelStatuses, totalTotes,isDriverAssigned,driverFirstName match the expected values.
## Parameters for verifyRoute
1. routeId (string):
Description: Specifies the ID of the route to verify.
Example: "123"
Purpose: This will verify the details of the route having ID "123".
2. routeSize (number):
Description: Specifies the expected size of the route.
Example: 50
Purpose: This will verify that the route created has the same route size as provided in the parameter routeSize.
3. fsaZone (string):
Description: Specifies the expected FSA zone of the route.
Example: "GTA – Brampton"
Purpose: This will verify that the route created has the same FSA zone as provided in the parameter fsaZone.
4. routeStatus (string):
Description: Specifies the expected status of the route.
Example: "Route_Created"
Purpose: This will verify that the route created has the same route_status as provided in the parameter routeStatus.
5. parcelStatuses (string[]):
Description: Specifies the expected statuses of parcels within the route.
Example: ["Package_Scanned", "Tote_Assigned"]
Purpose: This will verify that the parcels within the route have the same statuses as provided in the parameter parcelStatus.
6. totalTotes (number) :
Description: Specifies number of totes which is assign to route.
Example: ["Package_Scanned", "Tote_Assigned"]
Purpose: This will verify route is created with the same tote Size which is provide under the totalTotes parameter
7. isDriverAssigned (boolean) :
Description: Specifies is driver is assigned to route or not.
Example: true or false
Purpose: This will verify driver is assigned to route or not
8. driverFirstName (string) : (optional parameter)
Description: Specifies if driver is assigned to route then verify assign with same driver name.
Example: "Asif"
Purpose: if driverName is provide in parameter then it will verify driver is assigned with same driver name.

## Function : assignDriverToRoute
 The assignDriverToRoute function is designed to assign the driver to given route.
## Parameters for assignDriverToRoute
1. routeId (string):
Description: Specifies the ID of the route for which we have to assign driver.
Example: "123"
Purpose: This will assign the driver to route having ID "123"..
2. driverName (string):
Description: Specifies the driver name which we need to assign to route.
Example: "Asif"
Purpose: This will assign driver having name "Asif" to given route.

## Function : verifyRouteStatus
 The verifyRouteStatus function is designed to verify the details of a tote based on the provided parameters. It checks routeId and expectedStatus match the expected values.
## Parameters for verifyBatch
1. routeId (string):
Description: Specifies the ID of the route to verify.
Example: "123"
Purpose: This will verify the details of the route having ID "123"..
2. expectedStatus (string):
Description: Specifies the expected status of the route.
Example: "Route_Created"
Purpose: This will verify that the route_status for route.
 
 ### Function : scanSomePackagesFromRoute
The function scanSomePackagesFromRoute scans 50% of the unscanned packages from a specified route based on the given parcel status. It fetches the tracking numbers, calculates how many packages need to be scanned, and scans them. It ensures that scanned packages are removed from the unscanned list.
### Parameters:
1. routeId (string): The ID of the route from which to select packages for scanning.
parcelStatus (string): The status of the parcels that should be scanned (e.g., "pending", "in transit").

### Function  : verifyRouteContainsOnlyScannedPackages
The function verifyRouteContainsOnlyScannedPackages ensures that all packages within a specified route (based on the route ID) and their status match the list of scanned packages. It verifies that the count of packages retrieved from the route equals the count of scanned packages.

### Parameters:
1. routeId (string): The ID of the route being verified.
parcelStatus (string[]): An array of parcel statuses to filter packages in the route (e.g., ["scanned", "in transit"]).

### Function  :
The function verifyRouteIsPresentOnRouteWidget checks if a specific route, identified by its route ID, is present in the route widget by making an API call and verifying the response status.
### Parameters:
1. routeId (string): The unique identifier of the route to verify its presence on the route widget.

### Function  : searchRouteOnLiveTrackingByRouteId
The searchRouteOnLiveTrackingByRouteId function searches for a route in the live tracking widget using a given routeId and retrieves the corresponding route ID displayed in the tracking details.
### Parameters:
1. routeId (number): The unique identifier of the route to search in the live tracking widget.

### Function  :
The searchRouteOnLiveTrackingByDriverName function searches for routes in the live tracking widget based on the provided driver’s name and retrieves the name displayed in the tracking details.
### Parameters:
1. driverName (string): The name of the driver whose route needs to be searched.

### Function : clickOnRouteIdLinkAndVerifyNavigation
This function verifies the navigation after clicking on a route ID link in the application. Here's the breakdown.
To ensure that clicking on a route ID link navigates to the correct URL, and the route ID is passed as a query parameter in the URL.
### Parameters:
1. routeId (string): The route ID to verify in the link and the navigation.

### Function : clickOnMoreInfoButtonForLiveTracking
To simulate a user clicking on the "More Info" button in the live tracking section and introduce a short delay to account for any loading or actions triggered by the button click.
### Parameters:
This function does not take any parameters.

### Function : extractUIDataForLiveTracking
This function is designed to extract relevant data from the Live Tracking UI by iterating through a collection of package detail rows and fetching the associated information for various icons.

### Function : extractDetail
This function is designed to extract specific detail text from an HTML element based on a given label. It searches for a span element that contains the specified label and processes its text content to return the desired value.
### Parameters:
1. item (ElementHandle):
The parent HTML element containing the target span.
2. label (string):
The specific text label used to identify the span element within the item.

### Function : fetchAPIDataForLiveTracking
This function retrieves live tracking data for a specified route ID by making an API request.
### Parameters:
1. routeId (string):
The unique identifier for the route whose package details need to be fetched.

### Function : compareDataForUIAndAPI
This function compares live tracking data retrieved from the UI and API to ensure they are consistent.
### Parameters:
1. uiData (Array):
An array of objects representing live tracking data displayed in the UI.
2. apiData (Array):
An array of objects representing live tracking data retrieved from the API.

### Function : rejectMultipleRoutes
This function is used to reject multiple routes by iterating through a list of route IDs and calling another function to reject each route individually.
### Parameters:
1. routeIds (Array of Strings):
A list of route IDs (in string format) that need to be rejected.

### Function : takeScreenShortOfLiveTracking
This function captures a screenshot of the live tracking page, saves it in a specified directory, and ensures that the directory exists before taking the screenshot.

### Function : clickOnExpandButton
This function clicks on the "expand" button in the first row of a table. It ensures that the button exists, clicks on it, and waits for a brief period before completing the action.
### Parameters:
1. page (type: Page): The Playwright page object representing the browser page. This is passed to the function to interact with the elements on the page.

### Function : terminatesRoute
This function handles the process of terminating a route by searching for it using a routeId, selecting a termination status from a dropdown, and submitting the termination action. The function also interacts with several UI elements to apply filters and confirm the termination process.
### Parameters:
1. routeId (type: string): This is the unique identifier for the route to be terminated. It is used to search for the route in the system.
2. terminationStatus (type: string): The status that will be applied to the route upon termination (e.g., "Completed", "Cancelled").

### Function : verifyRouteDetails
This function verifies that the details of a route, passed in the routeDetails parameter, match the data retrieved from an API response (routeData). It performs several assertions to ensure the consistency of route information, including the route ID, name, status, parcels, and driver assignment. It uses logging to track each verification step.
### Parameters:
1. routeDetails (type: object): The expected route details, which include the following properties:
2. routeId (string): The unique identifier for the route.
3. routeConvention (string): The expected route name or convention.
4. fsaZone (string): The expected FSA (Forward Sortation Area) zone.
5. routeStatus (string): The expected status of the route (e.g., "Active", "Completed").
6. totalParcels (number): The expected total number of parcels on the route.
7. parcelStatus (string): The expected status of each parcel (e.g., "Delivered", "Pending").
8. totalTotes (number): The expected total number of totes on the route.
9. isDriverAssigned (boolean): Whether a driver is assigned to the route.
10. driverName (string): The name of the assigned driver (if applicable).

### Function : rescheduleRoute
This function is responsible for rescheduling a route by updating the route's start time. It performs the following steps: resetting filters, searching for the route, filling in the new start time, and submitting the changes.
### Parameters:
1. routeId (type: string): The unique identifier for the route that needs to be rescheduled.
2. routeStartTime (type: string): The new start time for the route. It should be in an appropriate format, such as YYYY-MM-DD HH:mm:ss.

### Function : markToteMissing
The markToteMissing function is designed to mark a specific number of totes as missing for a given route. It interacts with the page elements to select and submit the missing totes, and then validates the success of the operation.
### Parameters:
1. routeId (type: string): The unique identifier for the route from which the totes are being marked as missing.
2. noOfTotes (type: number): The number of totes to be marked as missing. This determines how many checkboxes will be selected for marking the totes as missing.

### Function : splitRoute
The splitRoute function is designed to split a route by selecting a specified number of totes to keep in the route. The function interacts with the page elements to open the split route modal, select the appropriate totes, and confirm the split. It also handles the option to select all totes and includes validation for success and error scenarios.
### Parameters:
1. routeId (type: string): The unique identifier for the route that will be split.
2. noOfTotesToKeep (type: number): The number of totes that should be kept within the route.
3. selectAll (type: boolean, optional): A flag that indicates whether all totes should be selected. If true, all totes will be selected for the route; otherwise, only the specified number of totes will be kept.