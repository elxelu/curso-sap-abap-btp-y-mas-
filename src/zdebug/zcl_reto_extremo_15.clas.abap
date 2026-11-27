CLASS zcl_reto_extremo_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    METHODS ajustar_importe
      IMPORTING iv_n              TYPE i
      RETURNING VALUE(rv_importe) TYPE i.
    METHODS calcular_bonus
      IMPORTING iv_total        TYPE i
      RETURNING VALUE(rv_bonus) TYPE i.
ENDCLASS.

CLASS zcl_reto_extremo_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_total       TYPE i.
    DATA lv_bonus       TYPE i.
    DATA lv_bonus_total TYPE i.

    DO 30 TIMES.
      lv_total = lv_total + ajustar_importe( sy-index ).

      IF sy-index MOD 10 = 0.
        lv_bonus = calcular_bonus( lv_total ).
        lv_total = lv_total + lv_bonus.
        lv_bonus_total = lv_bonus.
      ENDIF.
    ENDDO.

    out->write( |Total { lv_total } con bonus acumulado { lv_bonus_total }| ).
  ENDMETHOD.

  METHOD ajustar_importe.
    rv_importe = iv_n * 10.

    IF iv_n MOD 3 = 0.
      rv_importe = rv_importe - 10.
    ELSEIF iv_n MOD 5 = 0.
      rv_importe = rv_importe + 20.
    ELSEIF iv_n MOD 15 = 0.
      rv_importe = rv_importe - 50.
    ENDIF.
  ENDMETHOD.

  METHOD calcular_bonus.
    rv_bonus = iv_total DIV 100.
  ENDMETHOD.

ENDCLASS.
