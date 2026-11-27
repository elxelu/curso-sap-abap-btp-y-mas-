CLASS zcl_debug_tablas_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_debug_tablas_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    TYPES: BEGIN OF ty_producto,
             id     TYPE i,
             nombre TYPE string,
             stock  TYPE i,
           END OF ty_producto.
    TYPES tt_productos TYPE STANDARD TABLE OF ty_producto WITH EMPTY KEY.

    DATA ls_producto    TYPE ty_producto.
    DATA lt_productos   TYPE tt_productos.
    DATA lv_sin_stock   TYPE i.
    DATA lv_total_stock TYPE i.

    ls_producto = VALUE #( id = 1 nombre = `Teclado` stock = 10 ).
    APPEND ls_producto TO lt_productos.

    ls_producto = VALUE #( id = 2 nombre = `Ratón` stock = 0 ).
    APPEND ls_producto TO lt_productos.

    ls_producto = VALUE #( id = 3 nombre = `Monitor` stock = 3 ).
    APPEND ls_producto TO lt_productos.

    READ TABLE lt_productos INTO ls_producto WITH KEY id = 3.

    READ TABLE lt_productos INTO ls_producto WITH KEY id = 7.

    LOOP AT lt_productos INTO ls_producto.
      lv_total_stock = lv_total_stock + ls_producto-stock.
      IF ls_producto-stock = 0.
        lv_sin_stock = lv_sin_stock + 1.
      ENDIF.
    ENDLOOP.

    out->write( |Sin stock { lv_sin_stock } y { lv_total_stock } unidades| ).
  ENDMETHOD.

ENDCLASS.
