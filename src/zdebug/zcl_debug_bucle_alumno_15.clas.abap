CLASS zcl_debug_bucle_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_bucle_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_total      TYPE i.
    DATA lv_restantes  TYPE i VALUE 10.
    DATA lv_vueltas    TYPE i.
    DATA lv_intentos   TYPE i.

    DO 4 TIMES.
      lv_total = lv_total + 10.
    ENDDO.

    WHILE lv_restantes > 0.
      lv_restantes = lv_restantes - 2.
      lv_vueltas = lv_vueltas + 1.
    ENDWHILE.

    DO.
      lv_intentos = lv_intentos + 1.
      IF lv_intentos = 3.
        EXIT.
      ENDIF.
    ENDDO.

    out->write( |{ lv_total } { lv_restantes } { lv_vueltas } { lv_intentos }| ).
  ENDMETHOD.

ENDCLASS.
