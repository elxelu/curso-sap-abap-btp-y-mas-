CLASS zcl_reto_final_extremo_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    TYPES tt_cuentas_db TYPE STANDARD TABLE OF zcuentas_15 WITH EMPTY KEY.
    TYPES tt_objetos    TYPE STANDARD TABLE OF REF TO zif_cuenta_15 WITH EMPTY KEY.

    METHODS sumar_saldos
      IMPORTING it_objetos      TYPE tt_objetos
      RETURNING VALUE(rv_total) TYPE i.

    METHODS informe
      IMPORTING iv_mes           TYPE i
                iv_total_inicial TYPE i
                it_objetos       TYPE tt_objetos
      RETURNING VALUE(rv_texto)  TYPE string.
ENDCLASS.

CLASS zcl_reto_final_extremo_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_nuevas    TYPE tt_cuentas_db.
    DATA lt_cuentas   TYPE tt_cuentas_db.
    DATA lt_objetos   TYPE tt_objetos.
    DATA lo_corriente TYPE REF TO zif_cuenta_15.
    DATA lv_mes       TYPE i.
    DATA lv_inicial   TYPE i.
    DATA lv_saldo     TYPE i.

    DELETE FROM zcuentas_15.

    lt_nuevas = VALUE #( ( id = 1 nombre = 'Ana'   tipo = 'A' saldo = 1000 )
                         ( id = 2 nombre = 'Luis'  tipo = 'C' saldo = 500 )
                         ( id = 3 nombre = 'Marta' tipo = 'A' saldo = 2000 )
                         ( id = 4 nombre = 'Pablo' tipo = 'C' saldo = 100 ) ).
    INSERT zcuentas_15 FROM TABLE @lt_nuevas.

    SELECT * FROM zcuentas_15 ORDER BY id INTO TABLE @lt_cuentas.

    LOOP AT lt_cuentas INTO DATA(ls_cuenta).
      CASE ls_cuenta-tipo.
        WHEN 'A'.
          APPEND NEW zcl_cuenta_ahorro_15( iv_nombre = ls_cuenta-nombre
                                           iv_saldo  = ls_cuenta-saldo ) TO lt_objetos.
        WHEN 'C'.
          IF lo_corriente IS NOT BOUND.
            lo_corriente = NEW zcl_cuenta_corriente_15( iv_nombre = ls_cuenta-nombre
                                                        iv_saldo  = ls_cuenta-saldo ).
          ENDIF.
          APPEND lo_corriente TO lt_objetos.
      ENDCASE.
    ENDLOOP.

    lv_inicial = sumar_saldos( lt_objetos ).

    DO 12 TIMES.
      lv_mes = sy-index.

      LOOP AT lt_objetos INTO DATA(lo_cuenta).
        lo_cuenta->aplicar_mes( lv_mes ).
      ENDLOOP.

      IF lv_mes MOD 6 = 0.
        out->write( informe( iv_mes           = lv_mes
                             iv_total_inicial = lv_inicial
                             it_objetos       = lt_objetos ) ).
      ENDIF.
    ENDDO.

    SELECT SUM( saldo ) FROM zcuentas_15 INTO @DATA(lv_total_bd).

    LOOP AT lt_objetos INTO DATA(lo_guardar).
      DATA(lv_id) = sy-tabix.
      lv_saldo = lo_guardar->get_saldo( ).
      UPDATE zcuentas_15 SET saldo = @lv_saldo WHERE id = @lv_id.
    ENDLOOP.

    out->write( |Total en memoria { sumar_saldos( lt_objetos ) } y en base de datos { lv_total_bd }| ).

    LOOP AT lt_objetos INTO DATA(lo_listado).
      out->write( |{ lo_listado->get_nombre( ) }: { lo_listado->get_saldo( ) }| ).
    ENDLOOP.
  ENDMETHOD.

  METHOD sumar_saldos.
    LOOP AT it_objetos INTO DATA(lo_cuenta).
      rv_total = rv_total + lo_cuenta->get_saldo( ).
    ENDLOOP.
  ENDMETHOD.

  METHOD informe.
    DATA lv_divisor TYPE i.
    DATA lv_media   TYPE i.
    DATA(lv_total) = sumar_saldos( it_objetos ).

    lv_divisor =  iv_mes.
    lv_media   = ( lv_total - iv_total_inicial ) DIV lv_divisor.

    rv_texto = |Mes { iv_mes }: total { lv_total } y crecimiento medio { lv_media } al mes|.
  ENDMETHOD.

ENDCLASS.
