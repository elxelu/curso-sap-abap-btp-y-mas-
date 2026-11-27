CLASS zcl_rectangulo_15_1 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_figura_15.
    METHODS constructor
      IMPORTING iv_base   TYPE i
                iv_altura TYPE i.
  PRIVATE SECTION.
    DATA mv_base   TYPE i.
    DATA mv_altura TYPE i.
ENDCLASS.

CLASS zcl_rectangulo_15_1 IMPLEMENTATION.

  METHOD constructor.
    mv_base   = iv_base.
    mv_altura = iv_altura.
  ENDMETHOD.

  METHOD zif_figura_15~calcular_area.
    rv_area = mv_base * mv_altura.
  ENDMETHOD.

ENDCLASS.
