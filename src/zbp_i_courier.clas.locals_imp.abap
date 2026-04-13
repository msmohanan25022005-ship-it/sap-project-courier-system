CLASS lhc_Courier DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Courier RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE Courier.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE Courier.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE Courier.

    METHODS read FOR READ
      IMPORTING keys FOR READ Courier RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK Courier.

ENDCLASS.

CLASS lhc_Courier IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
    " 1. Ensure there are keys to read
    CHECK keys IS NOT INITIAL.

    " 2. Fetch the corresponding records from the database table
    SELECT * FROM zcourier_t
      FOR ALL ENTRIES IN @keys
      WHERE parcel_id = @keys-ParcelId
      INTO TABLE @DATA(lt_courier_db).

    " 3. Map the database fields to the CDS View (RAP) structure
    LOOP AT lt_courier_db INTO DATA(ls_db).
      INSERT VALUE #(
        ParcelId           = ls_db-parcel_id
        ItemName           = ls_db-item_name
        Sender             = ls_db-sender
        Receiver           = ls_db-receiver
        Status             = ls_db-status
        CreatedBy          = ls_db-created_by
        CreatedAt          = ls_db-created_at
        LastUpdatedBy      = ls_db-last_updated_by
        LastUpdatedAt      = ls_db-last_updated_at
        LocalLastUpdatedAt = ls_db-local_last_updated_at
      ) INTO TABLE result.
    ENDLOOP.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_Z_I_COURIER DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_Z_I_COURIER IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
