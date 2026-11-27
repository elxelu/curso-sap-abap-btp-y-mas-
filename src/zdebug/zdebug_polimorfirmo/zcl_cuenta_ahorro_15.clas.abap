CLASS zcl_cuenta_ahorro_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_cuenta_15.
    METHODS constructor
      IMPORTING iv_nombre TYPE string
                iv_saldo  TYPE i.
  PRIVATE SECTION.
    DATA mv_nombre TYPE c LENGTH 4.
    DATA mv_saldo  TYPE i.
ENDCLASS.

CLASS zcl_cuenta_ahorro_15 IMPLEMENTATION.

  METHOD constructor.
    mv_nombre = iv_nombre.
    mv_saldo  = iv_saldo.
  ENDMETHOD.

  METHOD zif_cuenta_15~aplicar_mes.
    DATA lv_interes TYPE i.

    lv_interes = mv_saldo / 50.
    mv_saldo   = mv_saldo + lv_interes.

    IF iv_mes MOD 6 = 0.
      mv_saldo = mv_saldo + 10.
    ENDIF.
  ENDMETHOD.

  METHOD zif_cuenta_15~get_saldo.
    rv_saldo = mv_saldo.
  ENDMETHOD.

  METHOD zif_cuenta_15~get_nombre.
    rv_nombre = mv_nombre.
  ENDMETHOD.

ENDCLASS.
