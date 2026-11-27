CLASS zcl_debug_poli_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_poli_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_figuras TYPE TABLE OF REF TO zif_figura_15 WITH EMPTY KEY.
    DATA lv_total   TYPE i.

    lt_figuras = VALUE #( ( NEW zcl_cuadrado_15( iv_lado = 5 ) )
                          ( NEW zcl_rectangulo_15_1( iv_base = 4 iv_altura = 3 ) ) ).

    LOOP AT lt_figuras INTO DATA(lo_figura).
      lv_total = lv_total + lo_figura->calcular_area( ).
    ENDLOOP.

    out->write( |Área total { lv_total }| ).
  ENDMETHOD.

ENDCLASS.
