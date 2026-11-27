CLASS zcl_15_passenger_flight DEFINITION
  PUBLIC
  INHERITING FROM zcl_15_flight
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS Constructor IMPORTING i_carrier_id    TYPE /dmo/carrier_id
                                  i_connection_Id TYPE /dmo/connection_id
                                  i_plane_type    TYPE /dmo/plane_type_id
                        RAISING   zcx_c_abapd_no_connection.
  PROTECTED SECTION.
  PRIVATE SECTION.
  DATA seat_max TYPE /DMO/PLANE_SEATS_MAX.
ENDCLASS.



CLASS zcl_15_passenger_flight IMPLEMENTATION.
  METHOD constructor.

    super->constructor( i_carrier_id = i_carrier_id i_connection_id = i_connection_id i_plane_type = i_plane_type ).
        SELECT SINGLE maximumseats FROM  ZI_CABAPD_PASSENGER
                WHERE plane_type_id = @i_plane_type
                INTO @seat_max.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_c_abapd_no_connection.
    endif.

  ENDMETHOD.

ENDCLASS.
