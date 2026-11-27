CLASS zexperis_15tablas00 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZEXPERIS_15TABLAS00 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
***
***    TYPES: BEGIN OF ty_ejer1,
***             codigo     TYPE i,
***             nombre     TYPE string,
***             precio     TYPE i,
***             disponible TYPE abap_boolean,
***           END OF ty_ejer1.
***
***    DATA ls_ejer1_a TYPE  ty_ejer1.
***    DATA lt_ejer1_b TYPE TABLE OF ty_ejer1.
***
***    ls_ejer1_a-codigo = 50.
***    ls_ejer1_a-disponible = abap_true.
***
***    " Creas y asigna valores a una la estructura b1
***    DATA(ls_ejer1_b_1) = VALUE ty_ejer1( codigo = 1 ).
***
***    " Añade a la tabla b1 la estructura b1
***    APPEND ls_ejer1_b_1 TO lt_ejer1_b.
***
***    " Creas y asigna valores a una la estructura b2
***    DATA(ls_ejer1_b_2) = VALUE ty_ejer1( codigo = 2 ).
***
***    APPEND ls_ejer1_b_2 TO lt_ejer1_b.
***
***    " Añade a la tabla b1 el valor a mano
***    APPEND VALUE #( codigo = 3 ) TO lt_ejer1_b.
***
***    out->write( ls_ejer1_a ).
***    out->write( lt_ejer1_b ).
***    out->write( ls_ejer1_b_1 ).
***    out->write( ls_ejer1_b_2 ).

    TYPES: BEGIN OF ty_pedido,
             codigo     TYPE i,
             nombre     TYPE string,
             precio     TYPE i,
             disponible TYPE abap_boolean,
           END OF ty_pedido.


    DATA lt_pedido TYPE TABLE OF ty_pedido. " creo la tabla
    APPEND VALUE #( codigo = 1 nombre = 'P' ) TO lt_pedido  ."meto datos en la tabla
    APPEND VALUE #( codigo = 2 nombre = 'E' ) TO lt_pedido  ."meto datos en la tabla
    APPEND VALUE #( codigo = 3 nombre = 'C' ) TO lt_pedido  ."meto datos en la tabla
    APPEND VALUE #( codigo = 4 nombre = 'C' ) TO lt_pedido  ."meto datos en la tabla
    APPEND VALUE #( codigo = 5 nombre = 'E' ) TO lt_pedido  ."meto datos en la tabla
    APPEND VALUE #( codigo = 6 nombre = 'P' ) TO lt_pedido  ."meto datos en la tabla

    LOOP AT lt_pedido INTO DATA(lt_pedido_1).
      CASE lt_pedido_1-nombre.
        WHEN 'P'.
          out->write( |el numero { lt_pedido_1-codigo } esta pendiente| ).
        WHEN 'E'.
          out->write( |el numero { lt_pedido_1-codigo } esta enviado| ).
        WHEN otherS.
          out->write( |el numero { lt_pedido_1-codigo } ERROR ERROR ERROR| ).
      ENDCASE.
    ENDLOOP.
*    out->write( lt_ejer2 ).


  ENDMETHOD.
ENDCLASS.
