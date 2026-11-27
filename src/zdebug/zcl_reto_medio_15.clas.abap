CLASS zcl_reto_medio_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_reto_medio_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_producto  TYPE c LENGTH 5.
    DATA lv_precio    TYPE i VALUE 80.
    DATA lv_unidades  TYPE i VALUE 3.
    DATA lv_subtotal  TYPE i.
    DATA lv_descuento TYPE i.
    DATA lv_base      TYPE i.
    DATA lv_iva       TYPE i.
    DATA lv_total     TYPE i.

    lv_producto = 'Camiseta'.
    lv_subtotal = lv_precio * lv_unidades.

    IF lv_unidades > 3.
      lv_descuento = lv_subtotal * 15 / 100.
    ENDIF.

    lv_base  = lv_subtotal - lv_descuento.
    lv_iva   = lv_base * 21 / 100.
    lv_total = lv_base + lv_iva.

    out->write( |{ lv_producto }: { lv_total } EUR| ).
  ENDMETHOD.

ENDCLASS.
