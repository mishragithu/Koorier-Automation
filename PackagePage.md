## Function : verifyPackageStatus
   The verifyPackageStatus function is designed to verify the expected status for the parcels.
## Parameters for verifyPackageStatus 
1. trackingNumbers (string[]) :
    Only for provided trackingNumbers we will verify the status.
2. parcelStatus ( string[] ) :
    parcelStatus will specifies which statuses need to verify for provide trackingNumbers.

## Function : verifyPackageStatusOFRoute
     The verifyPackageStatusOFRoute function is designed to verify the expected status for the parcels.
## Parameters for verifyPackageStatus 
1. routeId (string) :
    Only provide routeId will fetch the parcels and fetch tracking number of each parcels and then further will verify the status based on tracking number.
2. parcelStatus ( string[] ) :
    parcelStatus will specifies which statuses need to verify for provide trackingNumbers.

## Function : markParcelsAsHpAndSla
   The markParcelsAsHpAndSla function is designed to mark specific parcels, received from a route, as either high priority or SLA (Service Level Agreement).
## Parameters for markParcelsAsHpAndSla
1. trackingNumbers (string[]):
Description: A list of tracking numbers corresponding to the parcels that need to be marked.
Example: ["123","1234"]
Purpose: Only the parcels with these tracking numbers will be marked as high priority or SLA.
2. type (string):
Description: Specifies the type of marking to apply to the parcels.
Example: "highPriority" or "sla"
Purpose: 
type = "highPriority" will mark the parcels as high priority.
type = "sla" will mark the parcels as SLA.

## Function : checkPriority
   The checkPriority function is designed to verify that specified parcels are marked as high priority and/or meet the Service Level Agreement (SLA) requirements.
## Parameters for checkPriority
1. highPriorityAndSla (string[]):
Description: A list of tracking numbers corresponding to the parcels that need to be verified.
Example: ["123","1234"]
Purpose: Only the parcels with these tracking numbers will be verified.
2. checkHighPriority (boolean):
Description: Specifies whether the function should check if the parcels are marked as high priority.
Example: true
Purpose: If set to true, the function will verify that the parcels listed in highPriorityAndSla are marked as high priority.
3. checkSla (boolean):
Description: Specifies whether the function should check if the parcels meet the SLA requirements.
Example: true
Purpose:  If set to true, the function will verify that the parcels listed in highPriorityAndSla meet the SLA requirements.

## Function : markPercentageOfParcels
   The markPercentageOfParcels function is designed to calculate the percentage of parcels on a given route that are marked as high priority or subject to a service level agreement (SLA).This function will internally no need to provide any parameters.

## Function : verifyTrackingDetails
    1.The verifyTrackingDetails function is designed to verify that the statuses provided by the UI match the statuses received from the server. This ensures consistency between the UI display and the server-side data.
    2.The verifyTrackingDetails function sends a POST request to the tracking API with the postalCode and trackingNumber. It then compares the tracking statuses from the server response with those displayed on the UI to ensure they are identical.
## Parameters for verifyTrackingDetails
1. postalCode: This is taken from the response of the packageDetails API. It is required to make the tracking API call.
2. trackingNumber: This is fetched from the route and is necessary to identify the package for which the tracking details are to be verified.

## Function : searchParcelOnParcelTrackingWidget
    The searchParcelOnParcelTrackingWidget function is designed to verify search parcels on parcels tracking widget.
## Parameters for searchParcelOnParcelTrackingWidget
1. routeId (string) :
    routeId is taken in parameter to search the parcels from given route only.
2. pageSize (string) :
    pageSize specifies the, how much data will need in single page.
3. context (GlobalContext) :
    In parameter context is provided to fetch the data from GlobalContext.

 ## Function : updateParcelAttributes 
 function is designed to update specific attributes of a parcel, such as SLA (Service Level Agreement) or HP (High Priority).
 ## Parameters:
1. trackingNumber: A string representing the tracking number of the parcel whose attributes need to be updated.
2. attributes: An object where the keys are attribute names (e.g., "SLA", "HP"), and the values are booleans indicating whether to add (true) or remove (false) the attribute. The value can also be undefined, in which case the attribute is skipped.

## Function : compareParcelTrackingData 
function is designed to compare parcel tracking data fetched from two different sources:
 ## Parameters:
1. API Data: The data retrieved through an API call for the specified parcel's tracking number.
2. UI Data: The data displayed on the UI for the same parcel.

### Function getUIDataForParcelTracking 
function extracts specific parcel tracking information from the UI of a web page. It collects details such as consignee name, special instructions, internal comments, cumulative attempt count, client code, company code, and attributes.

### Function Overview:
The getAPIDataForParcelTracking function retrieves parcel tracking information from an API using a given tracking number. It extracts key details such as consignee name, special instructions, internal comments, cumulative attempt count, client code, company code, and attributes from the API response.
### Parameters:
1. trackingNumber: The unique identifier for the parcel whose tracking data is being fetched from the API.

