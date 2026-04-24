## Feature File : driver.feature : Functionality of driver widget
Feature Description:
    This feature verifies that the user can successfully create different drivers under different scenarios using the Koorier App interface.

1. @create_driver - Executes scenarios where we need to create a multiple drivers.

## Feature File : vehicle.feature : Functionality of vehicle widget
Feature Description:
    This feature verifies that the user can successfully create different vehicles under different scenarios using the Koorier App interface.

1. @create_vehicle - Executes scenarios where we need to create a multiple vehicles.

## Feature File : driverRoster.feature : Functionality to add duty to a driver
Feature Description:
    This feature verifies that the user can successfully add duty for driver under different scenarios using the Koorier App interface.

1. @add_duty - Executes scenarios where we need to add duty for different drivers under the roster widget.

## Feature File : manifest_upload.feature : Manifest Upload Flow Functionality
Feature Description:
    This feature verifies that the user is able to upload a manifest file successfully through the Koorier App interface.

1. @manifest_upload - Executes the scenarios related to the manifest upload functionality.

## Feature File : batches.feature : Parcel Batch and Route Management  
Feature Description:
     This feature verifies that the user can successfully create and reject a batch under different scenarios using the Koorier App interface.

1. @create_batch - Executes scenarios where we need to create a batch.

2.  @reject_batch - Executes scenarios where we need to reject a batch.

3. @finalize_batch - Executes scenarios where we need to finalize a batch for creation of route.

## Feature File : RejectRoute.feature : Daily Route Management
Feature Description:
    This feature verifies that the user can successfully reject a route under different scenarios using the Koorier App interface.

1. @reject_route_with_Parcel_Tote_Assigned - Executes scenarios where all parcels are in the Tote_Assigned state for the same route.

2. @reject_route_with_some_Parcel_Scanned - Executes scenarios where 50% of the parcels are in the Scanned state and 50% are in the Tote_Assigned state for the same route.

3. @reject_route_with_All_Parcel_Scanned - Executes scenarios where all parcels are in the Scanned state for the same route.

## Feature File : RouteShorting.feature : Daily Route Short Functionality Management
Feature Description:
    This feature verifies that the user can successfully short a route under different scenarios using the Koorier App interface.

1. @short_route_with_Parcel_Tote_Assigned - Executes scenarios where all parcels are in the Tote_Assigned state for the same route.

2. @short_route_with_50%_parcels_scan -  Executes scenarios where 50% of the parcels are in the Scanned state and 50% are in the Tote_Assigned state for the same route.

3. @short_route_with_100%_parcels_scan - Executes scenarios where all parcels are in the Scanned state for the same route.

## Feature File : DriverAppFlow : Driver App Flow Management 
Feature Description:
    This feature verifies that the user can successfully assign a driver to a route under different scenarios using the Koorier App interface.

1. @driver_assignment - Executes scenarios where we need to assign a driver to a specific route.

2. @deliver_packages_with_random_statuses - Executes scenarios where we need to  deliver all the parcels of route with any random statuses.

3. @deliver_packages_with_constant_statuses - Executes scenarios where we need to  deliver all the parcels of route with any constant statuses. (i.e. - success,unsuccess,missing and damaged)

## Feature File : AssignMultipleToteToRoute : Assign More Than One Tote To Route Functionality

Feature Description:
    This feature verifies that the user can successfully create a route to assign more than one tote to route under different scenarios using the Koorier App interface.

1. @Create_Batch_With_Capacity_More_Than_20 - Executes scenarios where we need to create a route with a parcels capacity more than 20.

2. @Mark_Parcels_As_High_Priority - Executes scenarios where we need to mark parcels as High Priority.

3. @Mark_Parcels_As_SLA - Executes scenarios where we need to mark parcels as SLA.

4. @Mark_Parcels_As_Both_High_Priority_And_SLA - Executes scenarios where we need to mark parcels as High Priority as well as SLA.

5. @Create_Route_with_MultipleTotes - Executes scenarios where we need to create a route with multiple totes, including verification of multiple tote assignments.

6. @Verify_Parcels_Tracking - Executes scenarios where we need verify the parcels tracking verifications.
