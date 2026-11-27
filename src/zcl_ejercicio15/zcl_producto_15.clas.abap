CLASS zcl_producto_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
 TYPES ty_precio TYPE p LENGTH 8 DECIMALS 2.
    DATA nombre TYPE string.
    DATA precio TYPE p LENGTH 8 DECIMALS 2.

    METHODS aplicar_descuento      IMPORTING iv_porcentaje TYPE i.
    METHODS obtener_saldo RETURNING VALUE(rv_precio) TYPE ty_precio.
    METHODS retirar       IMPORTING iv_importe TYPE i.

ENDCLASS.



CLASS ZCL_PRODUCTO_15 IMPLEMENTATION.


  METHOD obtener_saldo.
    rv_precio = precio.
  ENDMETHOD.


  METHOD retirar.
    IF iv_importe <= precio.
      precio = precio - iv_importe.
    ENDIF.
  ENDMETHOD.


  METHOD aplicar_descuento.
    precio = precio + iv_porcentaje.
  ENDMETHOD.
ENDCLASS.
