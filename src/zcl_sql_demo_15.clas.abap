CLASS zcl_sql_demo_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_SQL_DEMO_15 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

      " PASO A: declaro una estructura con la misma forma que la tabla.
    " Es una "fila vacía" en memoria.
    DATA ls_alumno TYPE zalumnos_15.

    " PASO B: relleno los campos de la fila, uno a uno.
    " Con el guion se accede a cada campo: estructura-campo.
    " NO relleno 'client': ABAP lo hace solo.
    ls_alumno-id     = '0001'.
    ls_alumno-nombre = 'Ana'.
    ls_alumno-ciudad = 'Jerez'.
    ls_alumno-nota   = 8.
    " PASO C: inserto la fila en la tabla.
    INSERT zalumnos_15 FROM @ls_alumno.

    " PASO D: compruebo cómo ha ido.
    " sy-subrc = 0 significa que todo ha ido bien.
    IF sy-subrc = 0.
      out->write( |Alumno insertado. Filas afectadas: { sy-dbcnt }| ).
    ELSE.
      out->write( |No se pudo insertar. sy-subrc = { sy-subrc }| ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
