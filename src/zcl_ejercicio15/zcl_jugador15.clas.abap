CLASS zcl_jugador15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .



  PUBLIC SECTION.

      METHODS marcar RETURNING VALUE(rv_goles) TYPE i.
      class-METHODS obtener_goles_equipo RETURNING VALUE(rv_goles_equipo) TYPE i.
  PROTECTED SECTION.
  PRIVATE SECTION.
      data goles TYPE i.
  CLASS-DATA goles_total TYPE i.

ENDCLASS.



CLASS ZCL_JUGADOR15 IMPLEMENTATION.


  METHOD marcar.
  goles +=  1.
  goles_total += 1.

  rv_goles = goles.
  ENDMETHOD.


  METHOD obtener_goles_equipo.
    rv_goles_equipo = goles_total.
  ENDMETHOD.
ENDCLASS.
