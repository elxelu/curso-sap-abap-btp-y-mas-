CLASS zcl_debug_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    METHODS aplicar_descuento
      IMPORTING iv_importe          TYPE i
      RETURNING VALUE(rv_resultado) TYPE i.
ENDCLASS.

CLASS zcl_debug_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA(lv_precio) = 20.
    DATA(lv_unidades) = 3.
    DATA(lv_subtotal) = lv_precio * lv_unidades.
    DATA(lv_final) = aplicar_descuento( lv_subtotal ).
    out->write( lv_final ).
  ENDMETHOD.

  METHOD aplicar_descuento.
    rv_resultado = iv_importe - 10.
  ENDMETHOD.

ENDCLASS.
