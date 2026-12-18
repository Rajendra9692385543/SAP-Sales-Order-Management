CLASS lhc_ZI_SO_HEADER_3722 DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR zi_so_header_3722 RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR zi_so_header_3722 RESULT result.

    METHODS get_instance_features FOR INSTANCE FEATURES
      keys REQUEST requested_features FOR zi_so_header_3722 RESULT result.

    METHODS Approve FOR MODIFY
      keys FOR ACTION zi_so_header_3722~Approve RESULT result.

    METHODS Reject FOR MODIFY
      keys FOR ACTION zi_so_header_3722~Reject RESULT result.

    METHODS Submit FOR MODIFY
      keys FOR ACTION zi_so_header_3722~Submit RESULT result.

ENDCLASS.


CLASS lhc_ZI_SO_HEADER_3722 IMPLEMENTATION.

  METHOD get_instance_authorizations.

  ENDMETHOD.

  METHOD get_global_authorizations.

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

    MODIFY ENTITIES OF ZI_SO_HEADER_3722 IN LOCAL MODE
      ENTITY ZI_SO_HEADER_3722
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

    READ ENTITIES OF ZI_SO_HEADER_3722 IN LOCAL MODE
      ENTITY ZI_SO_HEADER_3722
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

    MODIFY ENTITIES OF ZI_SO_HEADER_3722 IN LOCAL MODE
      ENTITY ZI_SO_HEADER_3722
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

    READ ENTITIES OF ZI_SO_HEADER_3722 IN LOCAL MODE
      ENTITY ZI_SO_HEADER_3722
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

    MODIFY ENTITIES OF ZI_SO_HEADER_3722 IN LOCAL MODE
      ENTITY ZI_SO_HEADER_3722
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

    READ ENTITIES OF ZI_SO_HEADER_3722 IN LOCAL MODE
      ENTITY ZI_SO_HEADER_3722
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


ENDCLASS.
