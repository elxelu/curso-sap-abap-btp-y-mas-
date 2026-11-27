INTERFACE zif_cuenta_15 PUBLIC.
  METHODS aplicar_mes
    IMPORTING iv_mes TYPE i.
  METHODS get_saldo
    RETURNING VALUE(rv_saldo) TYPE i.
  METHODS get_nombre
    RETURNING VALUE(rv_nombre) TYPE string.
ENDINTERFACE.
