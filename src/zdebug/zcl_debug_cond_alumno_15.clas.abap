CLASS zcl_debug_cond_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_cond_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_temperatura TYPE i VALUE 28.
    DATA lv_aviso       TYPE string.
    DATA lv_estado      TYPE c LENGTH 1 VALUE 'E'.
    DATA lv_estado_txt  TYPE string.

    IF lv_temperatura >= 35.
      lv_aviso = `Calor extremo`.
    ELSEIF lv_temperatura >= 25.
      lv_aviso = `Calor`.
    ELSEIF lv_temperatura >= 15.
      lv_aviso = `Agradable`.
    ELSE.
      lv_aviso = `Frío`.
    ENDIF.

    CASE lv_estado.
      WHEN 'P'.
        lv_estado_txt = `Pendiente`.
      WHEN 'E'.
        lv_estado_txt = `Enviado`.
      WHEN 'C'.
        lv_estado_txt = `Cancelado`.
      WHEN OTHERS.
        lv_estado_txt = `Desconocido`.
    ENDCASE.

    out->write( |{ lv_aviso } / { lv_estado_txt }| ).
  ENDMETHOD.

ENDCLASS.
