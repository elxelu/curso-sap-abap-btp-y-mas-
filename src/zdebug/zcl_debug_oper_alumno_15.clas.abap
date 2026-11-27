CLASS zcl_debug_oper_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_oper_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_horas   TYPE i VALUE 50.
    DATA lv_por_dia TYPE i VALUE 8.
    DATA lv_dias    TYPE i.
    DATA lv_sobran  TYPE i.
    DATA lv_extra   TYPE i.

    DATA lv_curso   TYPE string VALUE `ABAP`.
    DATA lv_nivel   TYPE string VALUE `Inicial`.
    DATA lv_titulo  TYPE string.
    DATA lv_resumen TYPE string.

    lv_dias = lv_horas DIV lv_por_dia.

    lv_sobran = lv_horas MOD lv_por_dia.

    lv_extra = lv_horas + lv_por_dia * 2.

    lv_titulo = lv_curso && ` ` && lv_nivel.

    lv_resumen = |{ lv_titulo }: { lv_dias } días y { lv_sobran } horas|.

    out->write( lv_resumen ).
  ENDMETHOD.

ENDCLASS.
