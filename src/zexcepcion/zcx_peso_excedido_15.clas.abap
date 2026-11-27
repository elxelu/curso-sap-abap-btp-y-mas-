CLASS zcx_peso_excedido_15 DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  types ty_decimal type p LENGTH 5 DECIMALS 1. "creamos un tipo"

  DATA mv_peso TYPE ty_decimal READ-ONLY.
  DATA mv_limite TYPE ty_decimal READ-ONLY.


    INTERFACES if_t100_message .
    INTERFACES if_t100_dyn_msg .

    METHODS constructor
      IMPORTING
            iv_peso TYPE i
            iv_limite type i
        !textid   LIKE if_t100_message=>t100key OPTIONAL
        !previous LIKE previous OPTIONAL.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCX_PESO_EXCEDIDO_15 IMPLEMENTATION.


  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    super->constructor( previous = previous ).
    mv_peso = iv_peso.
    mv_limite = iv_limite.

    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
