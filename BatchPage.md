### Function: createBatch
  The createBatch function is designed to facilitate the creation of batches based on the specified parameters. This function can handle specific FSA zones or create a batch for all available FSA zones based on the provided inputs.
### Parameters
1. batchSize (string)
Description: This parameter specifies the capacity of the batch. The batch will be created up to the provided batch size.
Example: "50" - This would set the batch size to 50.
2. FSAZone (string[])
Description: This parameter takes an array of FSA zones for which the batch needs to be created.
Example: ["Zone1", "Zone2", "Zone3"] - This would create a batch for the specified zones: Zone1, Zone2, and Zone3.
3. selectAll (boolean)
Description: When this parameter is set to true, the function will create a batch for all available FSA zones, ignoring the FSAZone array.
Example: true - This would create a batch for all available FSA zones

### Function : rejectBatch
  The rejectBatch function is designed to facilitate the rejection of batches based on a specified batch ID. When a batch is rejected, all parcels within that batch will be converted to the order_batch_ready status.
### Parameters
1. batchId (string)
Description: This parameter specifies the ID of the batch that you want to reject.
Example: "123"
This example will reject the batch with the ID 123.

### Function : verifyBatch
 The verifyBatch function is designed to verify the details of a batch based on the provided parameters. It checks whether the batch ID, size, FSA zone, batch status, and parcel statuses match the expected values.
### Parameters
1. batchId (string):
Description: Specifies the ID of the batch to verify.
Example: "675436"
Purpose: This will verify the details of the batch having ID "675436".
2. batchSize (number):
Description: Specifies the expected size of the batch.
Example: 50
Purpose: This will verify that the batch created has the same batch size as provided in the parameter batchSize.
3. fsaZone (string):
Description: Specifies the expected FSA zone of the batch.
Example: "GTA – Brampton"
Purpose: This will verify that the batch created has the same FSA zone as provided in the parameter fsaZone.
4. batchStatus (string):
Description: Specifies the expected status of the batch.
Example: "Batch_Manual_Created"
Purpose: This will verify that the batch created has the same batch status as provided in the parameter batchStatus.
5. parcelStatus (string[]):
Description: Specifies the expected statuses of parcels within the batch.
Example: ["Package_Scanned", "Tote_Assigned"]
Purpose: This will verify that the parcels within the batch have the same statuses as provided in the parameter parcelStatus.

## Function : routeStartDate
  The routeStartDate function is designed to facilitate the provide start date during the creation of batches.This will calculate date and Time Automatically.

## Function : acceptBatch
  The acceptBatch function is designed to facilitate the acceptance of batch based on a specified batch ID.
## Parameters
1. batchId (string)
Description: This parameter specifies the ID of the batch that you want to accept.
Example: "123"
This example will accept the batch with the ID 123.

### Function : finalizeBatch
  The finalizeBatch function is designed to facilitate the finalize of batch based on a specified batch ID.
## Parameters
1. batchId (string)
Description: This parameter specifies the ID of the batch that you want to finalize.
Example: "123"
This example will finalize the batch with the ID 123.

### Function : checkRejectedRouteAvailableInBatchWidget
The checkRejectedRouteAvailableInBatchWidget function is an  TypeScript method that verifies the availability of batch details for a specific batch ID in the Batch Widget. It ensures that the API response is successful.
### Parameters:
1. batchId (number):
The unique identifier of the batch for which details are being checked.

### Function : checkMultipleCheckBox
The checkMultipleCheckBox function is an  TypeScript method designed to check checkboxes corresponding to specific batch IDs in a table-like structure on a web page. It ensures that the checkboxes for the specified batch IDs are located and selected.
### Parameters:
1. batchIds (string[]):
An array of batch IDs for which the checkboxes need to be checked.

### Function : handleMultipleBatches
The handleMultipleBatches function is an  method designed to perform various actions (e.g., accept, finalize, reject) on multiple batches using their IDs. It uses modular functions to operate on batches and logs the process for better traceability.
### Parameters:
1. actionType (string):
Specifies the action to perform on the batches. Possible values are "accept", "finalize", or "reject".
Determines the specific functions to invoke based on the action.
2. batchIds (string[]):
An array of batch IDs on which the specified action will be performed.

### Function : acceptMultipleBatches
The acceptMultipleBatches function is an  method that serves as a wrapper for handling the "accept" action on multiple batches. It utilizes the handleMultipleBatches function to perform the operation.
### Parameters:
1. batchIds (string[]):
An array of batch IDs to be processed for the "accept" action.

### Function : finalizeMultipleBatches
The finalizeMultipleBatches function is an  wrapper designed to handle the "finalize" action for multiple batches. It utilizes the handleMultipleBatches method to perform the core functionality, ensuring consistency and reusability.
### Parameters:
1. batchIds (string[]):
An array of batch IDs to be processed for the "finalize" action.

### Function : rejectMultipleBatches
The rejectMultipleBatches function is an  method that acts as a wrapper for rejecting multiple batches. It utilizes the handleMultipleBatches function to perform the "reject" action on the provided batch IDs.
### Parameters:
1. batchIds (string[]):
An array of batch IDs that need to be rejected.

### Function : getMultipleBatchIds
The getMultipleBatchIds function is an  method that retrieves multiple batch IDs based on a given prefix. It loops through a range of numbers (1 to 5), constructs batch IDs, fetches the corresponding context values, and returns an array of valid batch IDs.
### Parameters:
1. prefix (string):
A prefix used to construct the batch IDs dynamically. The batch IDs are generated by appending numbers (1 through 5) to this prefix (e.g., "prefix 1", "prefix 2").

### Function : getMultipleBatchIds
The getMultipleBatchIds function is an  method that retrieves multiple batch IDs based on a given prefix. It loops through a range of numbers (1 to 5), constructs batch IDs, fetches the corresponding context values, and returns an array of valid batch IDs.
### Parameters:
1. prefix (string):
A prefix used to construct the batch IDs dynamically. The batch IDs are generated by appending numbers (1 through 5) to this prefix (e.g., "prefix 1", "prefix 2").

### Function : operateBatch
The operateBatch function is an  method that handles batch operations, such as applying a status update or performing a specific action on one or more batches. It accepts a batch ID or an array of batch IDs, performs necessary filtering, and applies the specified operation.
### Parameters:
1. batchIds (string | string[]):
A single batch ID (string) or an array of batch IDs (string[]). The function can handle both individual and multiple batches.
2. tab (ElementHandle):
The tab (likely a UI element) that needs to be clicked to activate the batch operation.
3. operation (ElementHandle):
The specific operation (button or action) that will be performed on the batch(es).

### Function : operateMultipleBatch
The operateMultipleBatch function is an  method that handles operations on multiple batches by performing actions such as filtering the batches, checking their corresponding checkboxes, and applying a specified operation. It processes each batch ID individually, ensuring the operation is applied to multiple batches in a sequential manner.
### Parameters:
1. batchIds (string[]):
An array of batch IDs to which the operation will be applied.
2. tab (ElementHandle):
The tab (UI element) to be clicked before filtering and operating on the batches.
3. operation (ElementHandle):
The specific operation (button or action) to be performed on the batches.

### Function : rescheduledBatchOrRoute
The rescheduledBatchOrRoute function is an  method that handles rescheduling for either a batch or a route in a workflow, based on the provided widget type (batch or route). It navigates to the appropriate section, applies necessary filters, and reschedules the batch or route with a new rescheduled time.
### Parameters:
1. widget (string):
The type of widget to interact with. Can be "batch" or "route". This determines whether the function will reschedule a batch or a route.
2. rescheduledTime (string):
The new time for rescheduling, formatted as a string (e.g., "2025-01-12T15:00:00").
3. dataTable (DataTable):
A Cucumber DataTable containing relevant data, such as batch ID or route ID, that will be used to filter the widget and perform the rescheduling.

### Function : filterBatchOnBatchWidget
The filterBatchOnBatchWidget function is an  method that filters batches in the batch widget by a specific batch ID. It interacts with the filter controls on the page, applies the filter, and waits for the results to load.
### Parameters:
1. batchId (string):
The batch ID to filter on in the batch widget.

### Function : reSequenceABatch
The reSequenceABatch function is an  method that re-sequences a batch identified by the given batchId. It performs the re-sequencing operation by invoking the operateBatch method with the appropriate parameters.
### Parameters:
1. batchId (string | number):
The ID of the batch to be re-sequenced. This can be provided as a string or a number, but it will be converted to a string for processing.

### Function : reSequenceBatch
The reSequenceBatch function is an  method that checks the status of a batch and attempts to re-sequence the batch if it is in the "SEQUENCING_INPROGRESS" status. It fetches the batch details, verifies the status, and calls the reSequenceABatch function to perform the re-sequencing if applicable.
### Parameters:
1. batchId (string):
The ID of the batch to check and potentially re-sequence.
2. widget (string):
The widget where the batch is located. This parameter helps in identifying which widget to search for the batch.

### Function : moveParcels
The moveParcels function is an  method that handles the process of moving parcels from multiple batches to either a new batch or an existing batch. It performs actions to select batches, move parcels, and update statuses, with the ability to create a new batch or select an existing batch based on the provided parameters.
### Parameters:
1. batchesData (Array of BatchInterface):
Contains details about multiple batches, including batch IDs and the parcels to be moved.
2. createNewBatch (boolean):
If true, a new batch will be created for the parcels. If false, the parcels will be moved to an existing batch.
3. moveParcelsTo (optional, string):
The batch ID where the parcels should be moved if createNewBatch is false. It must be provided in this case.

### Function : mergeBatches
The mergeBatches function is an  method that handles the process of merging multiple batches. It utilizes the operateMultipleBatch method to select and operate on the batches, and then submits the action to merge them. It also fills in the route start time and ensures that the operation is completed successfully.
### Parameters:
1. batchIds (Array of strings):
The list of batch IDs that need to be merged.

### Function : rescheduleBatch
The rescheduleBatch function is an method that allows for the rescheduling of a batch. It performs actions like filtering the batch by its ID, clicking on the necessary buttons, and filling in the new route start time to reschedule the batch.
### Parameters:
1. batchId (string):
The ID of the batch to be rescheduled.
2. routeStartTime (string):
The new route start time that should be set for the batch.
