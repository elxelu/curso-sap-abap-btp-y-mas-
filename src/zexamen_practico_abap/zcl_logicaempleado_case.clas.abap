CLASS zcl_logicaempleado_case DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_logicaempleado_case IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA(lv_option) = 3.
  case lv_option.
  when 1.

  when 2.
  when 3.
  when 4.
  when others.
  ENDCASE.
  ENDMETHOD.
ENDCLASS.
