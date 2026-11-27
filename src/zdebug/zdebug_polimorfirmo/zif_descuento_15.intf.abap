INTERFACE zif_descuento_15 PUBLIC.
  METHODS calcular
    IMPORTING iv_importe          TYPE i
    RETURNING VALUE(rv_descuento) TYPE i.
ENDINTERFACE.
