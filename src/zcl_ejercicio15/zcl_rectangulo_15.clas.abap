CLASS zcl_rectangulo_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    DATA ancho TYPE i.
    DATA alto TYPE i.

    METHODS constructor
      IMPORTING iv_ancho TYPE i
                iv_alto  TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_RECTANGULO_15 IMPLEMENTATION.


  METHOD constructor.
    ancho = iv_ancho.
    alto = iv_alto.
  ENDMETHOD.
ENDCLASS.
