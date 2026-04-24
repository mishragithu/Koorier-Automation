### Function : navigateToFleetDashboard
The navigateToFleetDashboard function is a simple method designed to navigate to the fleet dashboard by clicking the relevant widget tab.

### Function : assignDuty
The assignDuty function is an method designed to assign a duty to a driver, optionally assign a vehicle if required, and save the assignment. This function interacts with UI elements to select the appropriate driver and vehicle, based on input parameters, and then saves the duty assignment.
### Parameters:
1. driverName (string): The name of the driver to assign the duty to.
2. registrationNumber (string): The registration number of the vehicle (only needed if isVehicleAssigned is false).
3. isVehicleAssigned (boolean): A flag to indicate whether a vehicle is assigned (false means vehicle selection will be made, true means no vehicle selection is needed).

### Function : filterRosters
The filterRosters function is an method designed to fetch and filter a list of rosters based on a specific driver's name and route ID. It interacts with the roster API, retrieves the list of rosters for the current date, and then filters out the ones that match the given driverName and routeId.
### Parameters:
1. driverName (string): The name of the driver to filter the rosters by.
2. routeId (any): The ID of the route to filter the rosters by. The value is converted to a string for comparison.