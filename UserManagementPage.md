### Function Overview: createUser
The createUser function is designed to automate the creation of users with different roles (e.g., admin, driver, CSR, supervisor, client) within an application. The function interacts with various input fields and dropdowns to fill in the user details and complete the user creation process, logging each step for debugging and traceability. It includes conditional logic to handle different role types, perform additional actions based on the role, and handle potential errors during user creation.
### Parameters:
1. role (type: string): The role of the user to be created. It determines the fields and actions specific to that user role.
2. firstName (type: string): The first name of the user.
3. lastName (type: string): The last name of the user.
4. username (type: string): The username of the user.
5. password (type: string): The password for the user account.
6. vehicle (type: string, optional): A vehicle associated with the driver (only required for the "driver" role).

### Function : expectSuccessDialog
The expectSuccessDialog function is a utility function designed to verify that a success dialog appears after an action, such as user creation. It checks for the visibility of the success dialog and waits for a specified timeout to ensure the dialog is properly rendered before continuing with the next steps in the script.

###  Function: fillDriverDetails
The fillDriverDetails function is used to automate the process of filling in the details for a driver. It handles the input of driver-specific data on a form, including details like the driver's license, contact information, vehicle assignment, and address. The function can be used for both new driver creation (when isEdit is false) or for updating existing driver details (when isEdit is true).
### Parameters:
1. firstName (string):
The driver's first name, used to personalize the driver's email and other fields.
2. lastName (string):
The driver's last name, also used to personalize the driver's email and other fields.
3. workEmail (string, optional):
The work email address of the driver. If isEdit is true, this value will be used to update the email address. If isEdit is false, the email is generated automatically using the firstName and lastName.
4. isEdit (boolean, default false):
A flag to determine if the function should fill in the details for a new driver or edit an existing driver's details. If set to true, the function assumes the details are being updated and will fill the workEmail parameter. If set to false, the function will automatically generate data like email, phone number, and license.
5. vehicle (string, optional):
The type of vehicle assigned to the driver. If provided, it will be selected from the available vehicle options in the form.

### fillClientDetails Function:
The fillClientDetails function is designed to automate the process of filling in the details for a client. It populates the client-specific information such as business name, client code, company code, service area, address, and other relevant fields in a form. This function can be used to create or update a client profile in an application.

###  Function : editDriver
The editDriver function automates the process of editing an existing driver's details. It updates the driver's work email and submits the changes based on the provided data from a DataTable. The function performs actions like navigating to the driver profile section, filling in updated driver details, and submitting the changes.
### Parameters:
1. dataTable: DataTable: A DataTable that contains the driver's information to be updated. The function extracts details like the driver's first name, last name, login name, and uses them to retrieve and update the driver details.