CLASS lcl_stock DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS setInitial FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Stock~setInitial.
    METHODS validateData FOR VALIDATE ON SAVE
      IMPORTING keys FOR Stock~validateData.
    METHODS evaluate FOR MODIFY
      IMPORTING keys FOR ACTION Stock~evaluate RESULT result.
ENDCLASS.
