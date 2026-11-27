CLASS zcl_reto_final_dificil_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    TYPES tt_matriculas TYPE STANDARD TABLE OF zmatriculas_15 WITH EMPTY KEY.

    METHODS aplicar_minimo
      CHANGING cv_pagado TYPE i.
ENDCLASS.

CLASS zcl_reto_final_dificil_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_nuevas     TYPE tt_matriculas.
    DATA lt_matriculas TYPE tt_matriculas.
    DATA lo_descuento  TYPE REF TO zif_descuento_15.
    DATA lv_descuento  TYPE i.
    DATA lv_pagado     TYPE i.
    DATA lv_recaudado  TYPE i.

    DELETE FROM zmatriculas_15.

    lt_nuevas = VALUE #( ( id = 1 alumno = 'Ana'   tipo = 'B' importe = 200 )
                         ( id = 2 alumno = 'Luis'  tipo = 'P' importe = 150 )
                         ( id = 3 alumno = 'Marta' tipo = 'N' importe = 300 )
                         ( id = 4 alumno = 'Pablo' tipo = 'B' importe = 90 )
                         ( id = 5 alumno = 'Sara'  tipo = 'P' importe = 75 ) ).
    INSERT zmatriculas_15 FROM TABLE @lt_nuevas.

    SELECT * FROM zmatriculas_15 ORDER BY id INTO TABLE @lt_matriculas.

    LOOP AT lt_matriculas INTO DATA(ls_matricula).
      CLEAR lo_descuento.

      CASE ls_matricula-tipo.
        WHEN 'B'.
          lo_descuento = NEW zcl_desc_becado_15( ).
        WHEN 'P'.
          lo_descuento = NEW zcl_desc_becado_15( ).
      ENDCASE.

      lv_descuento = lo_descuento->calcular( ls_matricula-importe ).
      lv_pagado    = ls_matricula-importe - lv_descuento.

      aplicar_minimo( CHANGING cv_pagado = lv_descuento ).

      UPDATE zmatriculas_15 SET pagado = @lv_pagado.

      lv_recaudado = lv_recaudado + lv_pagado.
    ENDLOOP.

    SELECT SUM( pagado ) FROM zmatriculas_15 INTO @DATA(lv_total_bd).

    out->write( |Recaudado { lv_recaudado }| ).
    out->write( |Total en base de datos { lv_total_bd }| ).
  ENDMETHOD.

  METHOD aplicar_minimo.
    CONSTANTS lc_minimo TYPE i VALUE 50.

    IF cv_pagado < lc_minimo.
      cv_pagado = lc_minimo.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
