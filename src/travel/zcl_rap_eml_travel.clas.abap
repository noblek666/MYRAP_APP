CLASS zcl_rap_eml_travel DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_rap_eml_travel IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA(lv_travel_uuid) = 'E404008045A3E5AB1900A7660AF093B4'.

*" step 1 - READ
*    READ ENTITIES OF ZI_RAP_Travel
*      ENTITY travel
*        FROM VALUE #( ( TravelUUID = lv_travel_uuid ) )
*      RESULT DATA(travels).
*
*    out->write( travels ).
*
*    " step 2 - READ with Fields
*    READ ENTITIES OF ZI_RAP_Travel
*      ENTITY travel
*        FIELDS ( AgencyID CustomerID )
*      WITH VALUE #( ( TravelUUID = lv_travel_uuid  ) )
*      RESULT DATA(travels1).
*    out->write( travels1 ).
*
*
*    " step 3 - READ with All Fields
*    READ ENTITIES OF ZI_RAP_Travel
*      ENTITY travel
*        ALL FIELDS
*      WITH VALUE #( ( TravelUUID = lv_travel_uuid ) )
*      RESULT DATA(travels2).
*
*    out->write( travels2 ).


* " step 4 - READ By Association
*    READ ENTITIES OF ZI_RAP_Travel
*      ENTITY travel BY \_Booking
*        ALL FIELDS WITH VALUE #( ( TravelUUID = lv_travel_uuid ) )
*      RESULT DATA(bookings).
*
*    out->write( bookings ).


*     " step 5 - Unsuccessful READ
*     READ ENTITIES OF ZI_RAP_Travel
*       ENTITY travel
*         ALL FIELDS WITH VALUE #( ( TravelUUID = '11111111111111111111111111111111' ) )
*       RESULT DATA(travelsx)
*       FAILED DATA(failedx)
*       REPORTED DATA(reportedx).
*
*     out->write( travelsx ).
*     out->write( failedx ).    " complex structures not supported by the console output
*     out->write( reportedx ).  " complex structures not supported by the console output

*" step 6 - MODIFY Update
*     MODIFY ENTITIES OF ZI_RAP_Travel
*       ENTITY travel
*         UPDATE
*           SET FIELDS WITH VALUE
*             #( ( TravelUUID  = lv_travel_uuid
*                  Description = 'I like RAP@openSAP' ) )
*
*      FAILED DATA(failed)
*      REPORTED DATA(reported).
*
*     out->write( 'Update done' ).
*
*
*     " step 6b - Commit Entities
*     COMMIT ENTITIES
*       RESPONSE OF ZI_RAP_Travel
*       FAILED     DATA(failed_commit)
*       REPORTED   DATA(reported_commit).


* " step 7 - MODIFY Create
*    MODIFY ENTITIES OF ZI_RAP_Travel
*      ENTITY travel
*        CREATE
*          SET FIELDS WITH VALUE
*            #( ( %cid        = 'MyContentID_1'
*                 AgencyID    = '70007'
*                 CustomerID  = '99'
*                 BeginDate   = cl_abap_context_info=>get_system_date( )
*                 EndDate     = cl_abap_context_info=>get_system_date( ) + 10
*                 Description = 'I like RAP@MANJUNATH' ) )
*
*     MAPPED DATA(mapped)
*     FAILED DATA(failed)
*     REPORTED DATA(reported).
*
*    out->write( mapped-travel ).
*
*    COMMIT ENTITIES
*      RESPONSE OF ZI_RAP_Travel
*      FAILED     DATA(failed_commit)
*      REPORTED   DATA(reported_commit).
*
*    out->write( 'Create done' ).

MODIFY ENTITIES OF ZI_RAP_Travel
      ENTITY travel
        DELETE FROM
          VALUE
            #( ( TravelUUID  = 'DA4BB18A33E31FE0B2D4C71BA8A3D8A2' ) )

     FAILED DATA(failed)
     REPORTED DATA(reported).

    COMMIT ENTITIES
      RESPONSE OF ZI_RAP_Travel
      FAILED     DATA(failed_commit)
      REPORTED   DATA(reported_commit).

    out->write( 'Delete done' ).


  ENDMETHOD.
ENDCLASS.
