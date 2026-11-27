CLASS zcl_debug_metodos_alumno_15 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    METHODS calcular_area
      IMPORTING iv_base        TYPE i
                iv_altura      TYPE i
      RETURNING VALUE(rv_area) TYPE i.
    METHODS repartir
      IMPORTING  iv_total    TYPE i
                 iv_personas TYPE i
      EXPORTING  ev_cada_uno TYPE i
                 ev_sobran   TYPE i.
    METHODS aplicar_recargo
      CHANGING cv_precio TYPE i.
    METHODS crear_titulo
      IMPORTING iv_curso         TYPE string
                iv_nivel         TYPE string
      RETURNING VALUE(rv_titulo) TYPE string.
ENDCLASS.

CLASS zcl_debug_metodos_alumno_15 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lv_area   TYPE i.
    DATA lv_cada   TYPE i.
    DATA lv_sobran TYPE i.
    DATA lv_precio TYPE i VALUE 50.
    DATA lv_titulo TYPE string.

    lv_area = calcular_area( iv_base = 6 iv_altura = 4 ).

    repartir( EXPORTING iv_total = 23 iv_personas = 4
              IMPORTING ev_cada_uno = lv_cada ev_sobran = lv_sobran ).

    aplicar_recargo( CHANGING cv_precio = lv_precio ).

    lv_titulo = crear_titulo( iv_curso = `ABAP` iv_nivel = `Basico` ).

    out->write( |{ lv_titulo }: area { lv_area }, { lv_cada } cada uno y sobran { lv_sobran }, precio { lv_precio }| ).
  ENDMETHOD.

  METHOD calcular_area.
    rv_area = iv_base * iv_altura.
  ENDMETHOD.

  METHOD repartir.
    ev_cada_uno = iv_total DIV iv_personas.
    ev_sobran   = iv_total MOD iv_personas.
  ENDMETHOD.

  METHOD aplicar_recargo.
    cv_precio = cv_precio + cv_precio DIV 10.
  ENDMETHOD.

  METHOD crear_titulo.
    rv_titulo = iv_curso && ` - ` && iv_nivel.
  ENDMETHOD.

ENDCLASS.
