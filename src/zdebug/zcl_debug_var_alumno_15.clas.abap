CLASS zcl_debug_var_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_var_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    CONSTANTS lc_max_alumnos TYPE i VALUE 20.

    DATA lv_matriculados TYPE i VALUE 15.
    DATA lv_libres       TYPE i.
    DATA lv_curso        TYPE string VALUE `ABAP`.

    lv_libres = lc_max_alumnos - lv_matriculados.

    lv_matriculados = lv_matriculados + 3.

    lv_libres = lc_max_alumnos - lv_matriculados.

    lv_curso = `ABAP Cloud`.

    out->write( |{ lv_curso }: quedan { lv_libres } plazas| ).
  ENDMETHOD.

ENDCLASS.
