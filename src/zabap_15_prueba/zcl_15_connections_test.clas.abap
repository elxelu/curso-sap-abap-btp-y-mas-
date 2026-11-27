CLASS zcl_15_connections_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_15_connections_test IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  data(lo_conexion) = new zcl_15_connections_test( ).

  ENDMETHOD.
ENDCLASS.
