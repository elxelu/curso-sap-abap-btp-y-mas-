CLASS zcl_excepcion_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.


    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_EXCEPCION_15 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA abap TYPE string.
  DATA posicion TYPE i.
  DATA prueba TYPE string.
  abap = 'hola mundo'.
  posicion = 10.
  try.
 prueba = substring( val = abap off = posicion len = 1 ).
 out->write( prueba ).
 CATCH CX_SY_RANGE_OUT_OF_BOUNDS.
 out->write( |error parametros incorrectos| ).
 ENDTRY.
  ENDMETHOD.
ENDCLASS.
