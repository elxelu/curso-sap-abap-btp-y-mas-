CLASS zcl_cuenta_corriente_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_cuenta_15.
    METHODS constructor
      IMPORTING iv_nombre TYPE string
                iv_saldo  TYPE i.
  PRIVATE SECTION.
    DATA mv_nombre TYPE string.
    DATA mv_saldo  TYPE i.
ENDCLASS.

CLASS zcl_cuenta_corriente_15 IMPLEMENTATION.

  METHOD constructor.
    mv_nombre = iv_nombre.
    mv_saldo  = iv_saldo.
  ENDMETHOD.

  METHOD zif_cuenta_15~aplicar_mes.
    CONSTANTS lc_nomina   TYPE i VALUE 100.
    CONSTANTS lc_comision TYPE i VALUE 5.

    mv_saldo = mv_saldo + lc_nomina - lc_comision.

    IF iv_mes MOD 4 = 0.
      mv_saldo = mv_saldo - 20.
    ENDIF.
  ENDMETHOD.

  METHOD zif_cuenta_15~get_saldo.
    rv_saldo = mv_saldo.
  ENDMETHOD.

  METHOD zif_cuenta_15~get_nombre.
    rv_nombre = mv_nombre.
  ENDMETHOD.

ENDCLASS.
