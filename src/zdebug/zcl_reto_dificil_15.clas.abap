CLASS zcl_reto_dificil_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    DATA mv_saldo      TYPE i VALUE 1000.
    DATA mv_comisiones TYPE i.

    METHODS ingresar
      IMPORTING iv_importe TYPE i.
    METHODS cobrar_comision
      IMPORTING iv_mes TYPE i.
    METHODS abonar_bonus.
ENDCLASS.

CLASS zcl_reto_dificil_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DO 6 TIMES.
      ingresar( 100 ).
      cobrar_comision( sy-index ).
      abonar_bonus( ).
    ENDDO.

    out->write( |Saldo { mv_saldo } con { mv_comisiones } comisiones| ).
  ENDMETHOD.

  METHOD ingresar.
    mv_saldo = mv_saldo + iv_importe.
  ENDMETHOD.

  METHOD cobrar_comision.
    IF mv_saldo MOD 3 = 0.
      mv_saldo = mv_saldo - 5.
    ENDIF.
    mv_comisiones = mv_comisiones + 1.
  ENDMETHOD.

  METHOD abonar_bonus.
    IF mv_saldo > 1300.
      mv_saldo = mv_saldo + mv_saldo / 100.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
