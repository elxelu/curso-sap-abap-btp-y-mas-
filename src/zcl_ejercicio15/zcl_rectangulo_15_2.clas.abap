CLASS zcl_rectangulo_15_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_RECTANGULO_15_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

      data(lo_rectangulo1) = new zcl_rectangulo_15( iv_ancho = 5 iv_alto = 3 ).
      data(lo_rectangulo2) = new zcl_rectangulo_15( iv_ancho = 16 iv_alto = 9 ).

  ENDMETHOD.
ENDCLASS.
