CLASS zcl_reto_final_medio_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    TYPES tt_alumnos TYPE STANDARD TABLE OF zalumnos_15 WITH EMPTY KEY.

    METHODS calificar
      IMPORTING iv_nota         TYPE zalumnos_15-nota
      RETURNING VALUE(rv_texto) TYPE string.

    METHODS analizar
      IMPORTING it_alumnos      TYPE tt_alumnos
      EXPORTING ev_suma         TYPE i
                ev_aprobados    TYPE i
                ev_mejor_nota   TYPE i
                ev_mejor_nombre TYPE string.
ENDCLASS.

CLASS zcl_reto_final_medio_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_nuevos       TYPE tt_alumnos.
    DATA lt_alumnos      TYPE tt_alumnos.
    DATA lv_recuperados  TYPE i.
    DATA lv_suma         TYPE i.
    DATA lv_aprobados    TYPE i.
    DATA lv_mejor_nota   TYPE i.
    DATA lv_mejor_nombre TYPE string.
    DATA lv_media        TYPE i.

    DELETE FROM zalumnos_15.

    lt_nuevos = VALUE #( ( id = 1 nombre = 'Ana'   nota = 9 )
                         ( id = 2 nombre = 'Luis'  nota = 4 )
                         ( id = 3 nombre = 'Marta' nota = 5 )
                         ( id = 4 nombre = 'Pablo' nota = 7 )
                         ( id = 5 nombre = 'Sara'  nota = 10 )
                         ( id = 6 nombre = 'Nuria' nota = 3 ) ).
    INSERT zalumnos_15 FROM TABLE @lt_nuevos.

    UPDATE zalumnos_15 SET nota = 5 WHERE nota < 5.
    lv_recuperados = sy-dbcnt.

    SELECT * FROM zalumnos_15 ORDER BY id INTO TABLE @lt_alumnos.

    LOOP AT lt_alumnos INTO DATA(ls_alumno).
      out->write( |{ ls_alumno-nombre }: { ls_alumno-nota } { calificar( ls_alumno-nota ) }| ).
    ENDLOOP.

    analizar( EXPORTING it_alumnos      = lt_alumnos
              IMPORTING ev_suma         = lv_suma
                        ev_aprobados    = lv_aprobados
                        ev_mejor_nota   = lv_mejor_nota
                        ev_mejor_nombre = lv_mejor_nombre ).

    lv_media = lv_suma / lines( lt_alumnos ).

    out->write( |Recuperaciones { lv_recuperados }| ).
    out->write( |Media { lv_media }| ).
    out->write( |Aprobados { lv_aprobados } de { lines( lt_alumnos ) }| ).
    out->write( |Mejor alumno { lv_mejor_nombre } con { lv_mejor_nota }| ).
  ENDMETHOD.

  METHOD calificar.
    IF iv_nota >= 9.
      rv_texto = `Sobresaliente`.
    ELSEIF iv_nota >= 7.
      rv_texto = `Notable`.
    ELSEIF iv_nota > 5.
      rv_texto = `Aprobado`.
    ELSE.
      rv_texto = `Suspenso`.
    ENDIF.
  ENDMETHOD.

  METHOD analizar.
    CONSTANTS lc_nota_aprobado TYPE i VALUE 5.

    LOOP AT it_alumnos INTO DATA(ls_alumno).
      ev_suma = ev_suma + ls_alumno-nota.

      IF ls_alumno-nota >= lc_nota_aprobado.
        ev_aprobados = ev_aprobados + 1.
      ENDIF.

      IF ls_alumno-nota > ev_mejor_nota.
        ev_mejor_nota = ls_alumno-nota.
      ENDIF.
      ev_mejor_nombre = ls_alumno-nombre.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
