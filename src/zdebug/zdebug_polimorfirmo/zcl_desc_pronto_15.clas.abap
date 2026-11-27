CLASS zcl_desc_pronto_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_descuento_15.
ENDCLASS.

CLASS zcl_desc_pronto_15 IMPLEMENTATION.

  METHOD zif_descuento_15~calcular.
    rv_descuento = iv_importe DIV 100 * 10.
  ENDMETHOD.

ENDCLASS.
