CLASS zcl_15_flight_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_15_flight_test IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  try.
  DATA(lo_flight) = new zcl_15_flight( i_carrier_id = 'SQ'
                                       i_connection_id = 0001
                                       i_plane_type = 'LCa' ).
  out->write( ' se ha creado el vuelo').
  CATCH  ZCX_C_ABAPD_NO_CONNECTION.
  out->write( ' No se ha creado el vuelo').
  ENDTRY.
  ENDMETHOD.
ENDCLASS.
