CLASS zcl_desc_becado_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_descuento_15.
ENDCLASS.

CLASS zcl_desc_becado_15 IMPLEMENTATION.

  METHOD zif_descuento_15~calcular.
    rv_descuento = iv_importe DIV 2.
  ENDMETHOD.

ENDCLASS.
