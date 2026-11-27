CLASS zcl_debug_sql_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_sql_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_nuevos TYPE STANDARD TABLE OF zalumnos_15 WITH EMPTY KEY.

    DELETE FROM zalumnos_15.

    lt_nuevos = VALUE #( ( id = 10 nombre = 'Pablo' nota = 3 )
                         ( id = 11 nombre = 'Sara'  nota = 7 )
                         ( id = 12 nombre = 'Nuria' nota = 5 )
                         ( id = 13 nombre = 'Ivan'  nota = 9 ) ).
    INSERT zalumnos_15 FROM TABLE @lt_nuevos.

    SELECT SINGLE * FROM zalumnos_00 WHERE id = 11 INTO @DATA(ls_sara).

    UPDATE zalumnos_15 SET nota = nota + 1 WHERE nota < 6.

    DELETE FROM zalumnos_15 WHERE nota >= 9.

    SELECT SINGLE * FROM zalumnos_15 WHERE id = 10 INTO @DATA(ls_pablo).

    SELECT COUNT(*) FROM zalumnos_15 INTO @DATA(lv_total).

    out->write( |Hay { lv_total } alumnos y Pablo tiene un { ls_pablo-nota }| ).
  ENDMETHOD.

ENDCLASS.
