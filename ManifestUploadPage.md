### Function : uploadManifest
The uploadManifest function automates the process of uploading a manifest file within the application. It allows for different configurations depending on whether the user is a client or not and processes the file before uploading it.
### Parameters:
1. manifestFileName: string: The name of the manifest file being uploaded.
2. inputFilePath: string: The path of the input manifest file.
3. outputFolder: string: The folder where the processed file should be saved.
4. isClient: boolean: A flag indicating if the user is a client or not, which affects the selection of the business name.

### Function : verifyManifestUpload
The verifyManifestUpload function is responsible for verifying whether a manifest upload is successful by checking the relevant data displayed in the UI and ensuring the manifest's attributes match expected values. This function also sets the manifestID in the context to be used later in other processes.
### Parameters:
1. manifestID: string: The ID of the manifest to be verified after upload.

### Function : getErrorDetails
The getErrorDetails function is designed to extract detailed error information from a manifest upload error summary on the webpage. It waits for the error summary to be visible, then gathers error details for each row, including tracking number, row number, and error message. These details are then returned as an array of objects for further processing or validation

### Function Description: updateManifestAttribute
The updateManifestAttribute function is used to update the "On Hold" attribute of a manifest based on the provided condition. It checks whether the "On Hold" icon should be added or removed, then attempts to click the respective icon based on the condition. If the icon is not found, an error is thrown.

### Function Description: filterManifestUsingBusinessName
The filterManifestUsingBusinessName function filters a manifest based on the provided business name. It first selects the business name from a dropdown, applies the selection, and then clicks the filter button to apply the filter.
### Parameters:
1. businessName (Type: string):
This is the business name that you want to filter the manifest by.
The businessName is passed to the function and used to select a corresponding option from a dropdown on the UI.

### Function: validateErrorsForWrongManifest 
function validates error details of a manifest against a set of expected errors. Here's a detailed breakdown of the function and its operation:
### Parameters:
1. errorDetails: A list of error objects that contain details of errors (e.g., invalid tracking ID, missing postal code, etc.) for each row in the manifest.