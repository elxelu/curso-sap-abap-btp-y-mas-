CLASS zcl_test_cuanta_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_CUANTA_15 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
**
**    DATA(lo_cuenta) = NEW zclase_15( ).
**    lo_cuenta->titular = 'Ana'.
**
**    lo_cuenta->ingresar( 100 ).                  " forma corta
**    lo_cuenta->retirar( iv_importe = 30 ).       " forma con nombre del parámetro
**
**    out->write( |Saldo de { lo_cuenta->titular }: { lo_cuenta->obtener_saldo( ) }| ).
**    " Saldo de Ana: 70
**
**    lo_cuenta->retirar( 500 ).                   " no hay saldo, no hace nada
**    out->write( |Saldo de { lo_cuenta->titular }: { lo_cuenta->obtener_saldo( ) }| ).
**    " Saldo de Ana: 70
**
    data(jugador1) = new zcl_jugador15(  ).
    data(jugador2) = new zcl_jugador15(  ).

    out->write( |el jugador 1 lleva :{ jugador1->marcar(  ) } goles.| ).
    out->write( |el jugador 1 lleva :{ jugador1->marcar(  ) } goles.| ).
    out->write( |el jugador 2 lleva :{ jugador2->marcar(  ) } goles.| ).
        out->write( |el jugador 1 lleva :{ zcl_jugador15=>obtener_goles_equipo(  ) }| ).
  ENDMETHOD.
ENDCLASS.
