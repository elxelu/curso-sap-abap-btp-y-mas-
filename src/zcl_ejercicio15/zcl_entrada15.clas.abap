CLASS zcl_entrada15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS confirmar RETURNING VALUE(rv_confir) TYPE abap_boolean.
  METHODS anular RETURNING VALUE(rv_anular) TYPE abap_boolean.
  METHODS obtener_ticket RETURNING VALUE(rv_devolver) TYPE string.
  methods construtor importing iv_comprador type string iv_zona type string.

  CLASS-METHODS obtener_vendidas RETURNING VALUE(rv_vendidas) type i.
  CLASS-METHODS obtener_ingreso RETURNING VALUE(rv_ingreso) type i.
  CLASS-METHODS obtener_libre importing rv_zona TYPE string  RETURNING VALUE(rv_libre) type i.
  CLASS-METHODS nueva_funcion.
  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA comprador TYPE string.
  DATA zona TYPE string.
  data precio TYPE i.
  DATA numero TYPE i.
  DATA funcion TYPE string.

ENDCLASS.



CLASS ZCL_ENTRADA15 IMPLEMENTATION.


  METHOD confirmar.

  ENDMETHOD.


  METHOD anular.

  ENDMETHOD.


  METHOD obtener_ticket.

  ENDMETHOD.


  METHOD obtener_ingreso.

  ENDMETHOD.


  METHOD obtener_libre.

  ENDMETHOD.


  METHOD obtener_vendidas.

  ENDMETHOD.


  METHOD nueva_funcion.

  ENDMETHOD.


  METHOD construtor.

  ENDMETHOD.
ENDCLASS.
