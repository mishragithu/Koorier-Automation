### Function :scanParcels
The function scanParcels scans a list of parcel tracking numbers using the provided tracking IDs, triggering the scanning action in the "Return To Sender Widget". It also waits for the system's loader to disappear before logging the success for each scan operation.
### Parameters:
1. parcels (string[]): This is an array of parcel tracking numbers that are to be scanned.
2. noOfParcelToScan (optional, number): This optional parameter defines the number of parcels to scan from the provided list. If not specified, all parcels in the list are scanned.

### Function :updateStatus
The function updateStatus updates the status of a list of parcels in a "Staged to Return To Sender" (RTS) tab. For each parcel, it searches for the tracking number, selects the appropriate status from a dropdown, and submits the updated status.
### Parameters:
1. parcels (string[]): An array of parcel tracking numbers whose status needs to be updated.
2. status (string[]): An array of statuses to set for each parcel. If there are more parcels than statuses, the function cycles through the statuses.
3. noOfParcelsToUpdate (optional, number): This optional parameter specifies how many parcels from the list to update. If not provided, all parcels in the list are updated.
