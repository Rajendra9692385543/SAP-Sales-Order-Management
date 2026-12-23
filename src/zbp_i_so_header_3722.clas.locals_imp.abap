
CLASS lhc_zi_so_item_3722 DEFINITION
  INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS CalculateItemDetails FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zi_so_item_3722~CalculateItemDetails.

ENDCLASS.


CLASS lhc_zi_so_item_3722 IMPLEMENTATION.


METHOD CalculateItemDetails.

  DATA lt_current_rows TYPE TABLE FOR READ RESULT zi_so_item_3722.
  DATA lt_master_records TYPE TABLE FOR READ RESULT zi_so_product_3722.
  DATA lt_product_keys TYPE TABLE FOR READ IMPORT zi_so_product_3722.
  DATA lt_update_records TYPE TABLE FOR UPDATE zi_so_item_3722.

  DATA lt_header_keys TYPE TABLE FOR READ IMPORT zi_so_header_3722.
  DATA lt_headers TYPE TABLE FOR READ RESULT zi_so_header_3722.
  DATA lt_all_items TYPE TABLE FOR READ RESULT zi_so_item_3722.
  DATA lt_header_updates TYPE TABLE FOR UPDATE zi_so_header_3722.

  DATA ls_product_key LIKE LINE OF lt_product_keys.
  DATA ls_row_work LIKE LINE OF lt_current_rows.
  DATA ls_product_work LIKE LINE OF lt_master_records.
  DATA ls_header LIKE LINE OF lt_headers.
  DATA ls_item LIKE LINE OF lt_all_items.

  DATA lv_total TYPE p LENGTH 16 DECIMALS 2.

  "--------------------------------------------------
  " 1. Read affected item records
  "--------------------------------------------------

  READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
    ENTITY zi_so_item_3722
    FIELDS ( ProductUUID Quantity )
    WITH CORRESPONDING #( keys )
    RESULT lt_current_rows.

  IF lt_current_rows IS INITIAL.
    RETURN.
  ENDIF.

  "--------------------------------------------------
  " 2. Collect product keys
  "--------------------------------------------------

  LOOP AT lt_current_rows INTO ls_row_work.

    IF ls_row_work-ProductUUID IS INITIAL.
      CONTINUE.
    ENDIF.

    CLEAR ls_product_key.

    ls_product_key-ProductUUID = ls_row_work-ProductUUID.
    ls_product_key-%is_draft = if_abap_behv=>mk-off.

    APPEND ls_product_key TO lt_product_keys.

  ENDLOOP.

  "--------------------------------------------------
  " 3. Read product master records
  "--------------------------------------------------

  IF lt_product_keys IS NOT INITIAL.

    READ ENTITIES OF zi_so_product_3722
      ENTITY zi_so_product_3722
      FIELDS ( ProductUUID UnitPrice CurrencyCode Unit )
      WITH lt_product_keys
      RESULT lt_master_records.

  ENDIF.

  "--------------------------------------------------
  " 4. Calculate item amounts
  "--------------------------------------------------

  LOOP AT lt_current_rows INTO ls_row_work.

    IF ls_row_work-ProductUUID IS INITIAL.
      CONTINUE.
    ENDIF.

    READ TABLE lt_master_records
      WITH TABLE KEY entity COMPONENTS
      ProductUUID = ls_row_work-ProductUUID
      INTO ls_product_work.

    IF sy-subrc <> 0.
      CONTINUE.
    ENDIF.

    APPEND VALUE #(
      %tky = ls_row_work-%tky
      Unit = ls_product_work-Unit
      UnitPrice = ls_product_work-UnitPrice
      CurrencyCode = ls_product_work-CurrencyCode
      ItemAmount = ls_row_work-Quantity * ls_product_work-UnitPrice
    ) TO lt_update_records.

  ENDLOOP.

  "--------------------------------------------------
  " 5. Update item records
  "--------------------------------------------------

  IF lt_update_records IS NOT INITIAL.

    MODIFY ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_item_3722
      UPDATE FIELDS ( Unit UnitPrice CurrencyCode ItemAmount )
      WITH lt_update_records.

  ENDIF.

  "--------------------------------------------------
  " 6. Collect affected sales order keys
  "--------------------------------------------------

  LOOP AT lt_current_rows INTO ls_row_work.

    APPEND VALUE #(
      SalesOrderUUID = ls_row_work-SalesOrderUUID
      %is_draft = ls_row_work-%is_draft
    ) TO lt_header_keys.

  ENDLOOP.

  "--------------------------------------------------
  " 7. Read affected sales order headers
  "--------------------------------------------------

  READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
    ENTITY zi_so_header_3722
    FIELDS ( SalesOrderUUID )
    WITH lt_header_keys
    RESULT lt_headers.

  "--------------------------------------------------
  " 8. Read all items belonging to those headers
  "--------------------------------------------------

  IF lt_headers IS NOT INITIAL.

    READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722 BY \_Items
      FIELDS ( SalesOrderUUID ItemAmount )
      WITH CORRESPONDING #( lt_headers )
      RESULT lt_all_items.

  ENDIF.

  "--------------------------------------------------
  " 9. Calculate total amount for each sales order
  "--------------------------------------------------

  LOOP AT lt_headers INTO ls_header.

    CLEAR lv_total.

    LOOP AT lt_all_items INTO ls_item
      WHERE SalesOrderUUID = ls_header-SalesOrderUUID.

      lv_total = lv_total + ls_item-ItemAmount.

    ENDLOOP.

    APPEND VALUE #(
      %tky = ls_header-%tky
      TotalAmount = lv_total
    ) TO lt_header_updates.

  ENDLOOP.

  "--------------------------------------------------
  " 10. Update sales order header totals
  "--------------------------------------------------

  IF lt_header_updates IS NOT INITIAL.

    MODIFY ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      UPDATE FIELDS ( TotalAmount )
      WITH lt_header_updates.

  ENDIF.

ENDMETHOD.
ENDCLASS.


CLASS lhc_ZI_SO_HEADER_3722 DEFINITION
  INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_instance_authorizations
      FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations
      FOR zi_so_header_3722 RESULT result.

    METHODS get_global_authorizations
      FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations
      FOR zi_so_header_3722 RESULT result.

    METHODS get_instance_features
      FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features
      FOR zi_so_header_3722 RESULT result.

    METHODS Approve FOR MODIFY
      IMPORTING keys FOR ACTION zi_so_header_3722~Approve RESULT result.

    METHODS Reject FOR MODIFY
      IMPORTING keys FOR ACTION zi_so_header_3722~Reject RESULT result.

    METHODS Submit FOR MODIFY
      IMPORTING keys FOR ACTION zi_so_header_3722~Submit RESULT result.

    METHODS InitializeHeader FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zi_so_header_3722~InitializeHeader.

ENDCLASS.


CLASS lhc_ZI_SO_HEADER_3722 IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.


  METHOD get_global_authorizations.

    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.

  ENDMETHOD.


  METHOD get_instance_features.

    READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      FIELDS ( Status )
      WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    result = VALUE #(
      FOR order IN orders
      (
        %tky = order-%tky

        %features-%action-Submit =
          COND #(
            WHEN order-Status = 'DRAFT'
            THEN if_abap_behv=>fc-o-enabled
            ELSE if_abap_behv=>fc-o-disabled
          )

        %features-%action-Approve =
          COND #(
            WHEN order-Status = 'SUBMITTED'
            THEN if_abap_behv=>fc-o-enabled
            ELSE if_abap_behv=>fc-o-disabled
          )

        %features-%action-Reject =
          COND #(
            WHEN order-Status = 'SUBMITTED'
            THEN if_abap_behv=>fc-o-enabled
            ELSE if_abap_behv=>fc-o-disabled
          )
      )
    ).

  ENDMETHOD.


  METHOD Approve.

    MODIFY ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      UPDATE FIELDS ( Status )
      WITH VALUE #(
        FOR key IN keys
        (
          %tky = key-%tky
          Status = 'APPROVED'
        )
      )
      FAILED failed
      REPORTED reported.

    READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    result = VALUE #(
      FOR order IN orders
      (
        %tky = order-%tky
        %param = order
      )
    ).

  ENDMETHOD.


  METHOD Reject.

    MODIFY ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      UPDATE FIELDS ( Status )
      WITH VALUE #(
        FOR key IN keys
        (
          %tky = key-%tky
          Status = 'REJECTED'
        )
      )
      FAILED failed
      REPORTED reported.

    READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    result = VALUE #(
      FOR order IN orders
      (
        %tky = order-%tky
        %param = order
      )
    ).

  ENDMETHOD.


  METHOD Submit.

    MODIFY ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      UPDATE FIELDS ( Status )
      WITH VALUE #(
        FOR key IN keys
        (
          %tky = key-%tky
          Status = 'SUBMITTED'
        )
      )
      FAILED failed
      REPORTED reported.

    READ ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    result = VALUE #(
      FOR order IN orders
      (
        %tky = order-%tky
        %param = order
      )
    ).

  ENDMETHOD.


  METHOD InitializeHeader.

    MODIFY ENTITIES OF zi_so_header_3722 IN LOCAL MODE
      ENTITY zi_so_header_3722
      UPDATE FIELDS ( OrderDate Status CurrencyCode )
      WITH VALUE #(
        FOR key IN keys
        (
          %tky = key-%tky
          OrderDate = cl_abap_context_info=>get_system_date( )
          Status = 'DRAFT'
          CurrencyCode = 'INR'
        )
      ).

  ENDMETHOD.

ENDCLASS.

