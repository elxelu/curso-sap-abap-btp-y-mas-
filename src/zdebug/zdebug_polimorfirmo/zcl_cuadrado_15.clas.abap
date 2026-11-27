CLASS zcl_cuadrado_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_figura_15.
    METHODS constructor
      IMPORTING iv_lado TYPE i.
  PRIVATE SECTION.
    DATA mv_lado TYPE i.
ENDCLASS.

CLASS zcl_cuadrado_15 IMPLEMENTATION.

  METHOD constructor.
    mv_lado = iv_lado.
  ENDMETHOD.

  METHOD zif_figura_15~calcular_area.
    rv_area = mv_lado * mv_lado.
  ENDMETHOD.

ENDCLASS.
