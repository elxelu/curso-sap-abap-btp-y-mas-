CLASS zcl_15_connections DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
      DATA departure_id TYPE /dmo/airport_from_id READ-ONLY.
  METHODS get_connections IMPORTING i_departure type /dmo/airport_from_id
                          RETURNING VALUE(r_connections) type zcert_connections.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_15_connections IMPLEMENTATION.
  METHOD get_connections.

    SELECT  carrier_id,  airport_from_id, airport_to_id, '-' as airport_via_id from  /dmo/connection where airport_from_id = @i_departure
            into table @r_connections.
  ENDMETHOD.

ENDCLASS.
