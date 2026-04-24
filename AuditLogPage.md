### Function : verifyAuditLog
The verifyAuditLog function is an method designed to verify audit logs for a specific entity type and entity ID. It checks changes made to a particular field by comparing its old and new values and optionally includes details about who made the modification.
### Parameters:
1. entityType (string): The type of the entity for which the audit log is being verified (e.g., Batch Status, driver's mobile number , parcel status updated by supervisor).
2. entityId (string): The unique identifier of the specific entity.
3. fieldName (string): The name of the field in the entity that has been modified.
4. fieldNewValue (string): The new value of the modified field.
5. fieldOldValue (string): The previous value of the modified field before the change.
modifiedBy (optional string): The identifier or name of the user who made the modification (optional).

### Function: auditLogVerifications
The auditLogVerifications function is an method designed to validate audit log entries against specific criteria. It fetches the audit log data, verifies the most recent entries for matches with the provided field values, and ensures the modifications meet expectations.
### Parameters:
1. params (any): An object containing the parameters required to fetch the audit log data (e.g., entity type, entity ID).
2. fieldName (string): The name of the field being verified in the audit log.
3. fieldNewValue (string): The expected new value of the field after modification.
4. fieldOldValue (string): The expected old value of the field before modification.
modifiedBy (optional string): The identifier of the user who made the modification (optional).

### Function : isNewEntry
The isNewEntry function is an method that determines whether a given audit log entry is considered "new" by comparing its modification timestamp (entry.modifiedAt) with a provided timestamp (modifiedAt).
### Parameters:
1. entry (any):
An object representing an audit log entry.
Expected to have a modifiedAt property (a timestamp string).

2. modifiedAt (string):
The reference timestamp to compare against.
Should be in a valid ISO 8601 date string format.

### Function : checkAuditLog
The checkAuditLog function is an method designed to validate that the retrieved audit log data matches the expected audit log data in terms of content and structure.
### Parameters:
1. logData (any):
Raw data fetched from the audit log.
Typically includes unfiltered or unsorted entries.
2. expectedData (Array):
The expected audit log entries, used to verify against the actual data.
Each entry contains fields like fieldName, fieldNewValue, and fieldOldValue.

### Function Description: filteredAuditLogData
The filteredAuditLogData function is an method that processes and filters raw audit log data to prepare it for validation or further operations.
### Parameters:
1. array (any):
The input audit log data, expected to have a data property containing an array of log entries.
Each entry is an object with at least fieldName, fieldNewValue, and fieldOldValue properties.
