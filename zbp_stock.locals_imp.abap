CLASS lcl_stock IMPLEMENTATION.
  METHOD setInitial.
    MODIFY ENTITIES OF ZI_StockAlert IN LOCAL MODE
      ENTITY Stock UPDATE FIELDS ( Status )
      WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'N' ) ).
  ENDMETHOD.
  METHOD validateData.
    READ ENTITIES OF ZI_StockAlert IN LOCAL MODE
      ENTITY Stock ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      IF row-OnHand < 0 OR row-ReorderPoint < 0.
        APPEND VALUE #( %tky = row-%tky ) TO failed-Stock.
        APPEND VALUE #( %tky = row-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = 'Quantities cannot be negative' ) ) TO reported-Stock.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD evaluate.
    READ ENTITIES OF ZI_StockAlert IN LOCAL MODE
      ENTITY Stock ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      DATA lv_status TYPE c LENGTH 1.
      IF row-OnHand < row-ReorderPoint.
        lv_status = 'L'.
      ELSE.
        lv_status = 'N'.
      ENDIF.
      MODIFY ENTITIES OF ZI_StockAlert IN LOCAL MODE
        ENTITY Stock UPDATE FIELDS ( Status )
        WITH VALUE #( ( %tky = row-%tky Status = lv_status ) ).
    ENDLOOP.
    READ ENTITIES OF ZI_StockAlert IN LOCAL MODE
      ENTITY Stock ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(updated).
    result = VALUE #( FOR item IN updated ( %tky = item-%tky %param = item ) ).
  ENDMETHOD.
ENDCLASS.
