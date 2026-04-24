###  Function: navigateToFleetDashboard
The navigateToFleetDashboard function is used to navigate to the Fleet Dashboard widget by clicking on the associated tab or button

###  Function: createVehicle
The createVehicle function automates the process of creating a new vehicle by filling out a series of form fields with relevant vehicle information, including registration details, type, fuel capacity, weight, and other attributes. After filling in the required details, it submits the form to create the vehicle.
### Parameters:
1. registrationNumber (string): The registration number of the vehicle to be created.

###  Function: editVehicle
The editVehicle function automates the process of editing an existing vehicle's details by first selecting a vehicle based on its registration number, navigating to the vehicle's profile, and then modifying its information. After editing the details, the function submits the changes.

###  Function: exportFunctionality
The exportFunctionality function automates the process of exporting data from a specific section of the Fleet Dashboard in different formats (CSV, Excel, PDF). It navigates to the Fleet Dashboard, clicks the export option, and then selects the appropriate export format.
### Parameters:
exportFormat: A string representing the desired export format. It can be one of the following:
"csv": For exporting data as a CSV file.
"excel": For exporting data as an Excel file.
"pdf": For exporting data as a PDF file.