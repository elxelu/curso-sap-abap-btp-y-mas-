CLASS zcl_debug_tipos_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_tipos_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_unidades     TYPE i VALUE 10.
    DATA lv_ciudad       TYPE c LENGTH 4.
    DATA lv_fecha_pedido TYPE d VALUE '20270101'.
    DATA lv_reparto_i    TYPE i.
    DATA lv_reparto_p    TYPE p LENGTH 8 DECIMALS 2.

    lv_ciudad = 'Sevilla'.

    lv_reparto_i = lv_unidades / 4.

    lv_reparto_p = lv_unidades / 4.

    out->write( |{ lv_ciudad } { lv_reparto_i } { lv_reparto_p }| ).
  ENDMETHOD.

ENDCLASS.
