CLASS zcl_pasteles_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PASTELES_15 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

**  DATA lt_pasteles TYPE STANDARD TABLE OF zpasteles_15 WITH EMPTY KEY.
**
**  " Ahora el # se resuelve solo porque lt_alumnos ya tiene tipo.
**  lt_pasteles = VALUE #(
**    ( id_pedido = '0005' pastel = 'Lucía'  sabor = 'Jerez'   raciones = 1 precio = 5  fecha_entrega = '19560426'  )
**    ( id_pedido = '0006' pastel = 'Carlos' sabor = 'Cádiz'   raciones = 5 precio = 5  fecha_entrega =  '13581201' )
**    ( id_pedido = '0009' pastel = 'juan'  sabor = 'magala' raciones = 3 precio = 15  fecha_entrega =  '' ) ).
**
**  INSERT zpasteles_15 FROM TABLE @lt_pasteles ACCEPTING DUPLICATE KEYS.
**
**  IF sy-subrc = 0.
**    out->write( |Alumnos insertados: { sy-dbcnt }| ).
**  ELSE.
**    out->write( |Algo ha fallado. sy-subrc = { sy-subrc }| ).
**  ENDIF.

*  SELECT pastel, sabor
*    FROM zpasteles_15
*    WHERE raciones > 5
*    INTO TABLE @DATA(lt_chocolate).
*
*  out->write( |1. Pedidos de chocolate: { sy-dbcnt }| ).
*  out->write( lt_chocolate ).

** " ============================================================
**    " BLOQUE DE PREPARACION (no tocar, salvo el nombre de la tabla)
**    " Deja la tabla con los 8 pedidos, igual para todos.
**    " ============================================================
**
**    " PASO 1: borro TODAS las filas de mi tabla.
    " (El DELETE lo explicaremos mas adelante. De momento, solo
    " sabed que vacia la tabla para empezar de cero.)
**    DELETE FROM zpasteles_15.                        " <<< CAMBIA el nombre de tu tabla

**    " PASO 2: preparo una tabla interna con los 8 pedidos.
**    DATA lt_pedidos TYPE STANDARD TABLE OF zpasteles_15 WITH EMPTY KEY.   " <<< CAMBIA el nombre de tu tabla
**
**    lt_pedidos = VALUE #(
**      ( id_pedido = '0001' pastel = 'Tarta de cumpleaños de chocolate' sabor = 'Chocolate' raciones = 12 precio = '38.50' fecha_entrega = '20261115' )
**      ( id_pedido = '0002' pastel = 'Tarta de fresa con nata'          sabor = 'Fresa'     raciones = 10 precio = '32.00' fecha_entrega = '20261120' )
**      ( id_pedido = '0003' pastel = 'Tarta de zanahoria'               sabor = 'Zanahoria' raciones = 8  precio = '28.75' fecha_entrega = '20261122' )
**      ( id_pedido = '0004' pastel = 'Tarta de queso con arándanos'     sabor = 'Queso'     raciones = 16 precio = '45.00' fecha_entrega = '20261128' )
**      ( id_pedido = '0005' pastel = 'Tarta infantil de Lacasitos'      sabor = 'Chocolate' raciones = 20 precio = '55.90' fecha_entrega = '20261205' )
**      ( id_pedido = '0006' pastel = 'Tarta de tres chocolates'         sabor = 'Chocolate' raciones = 14 precio = '41.00' fecha_entrega = '20261210' )
**      ( id_pedido = '0007' pastel = 'Tarta de limón y merengue'        sabor = 'Limón'     raciones = 12 precio = '36.50' fecha_entrega = '20261212' )
**      ( id_pedido = '0008' pastel = 'Tarta de cumpleaños de unicornio' sabor = 'Vainilla'  raciones = 24 precio = '62.00' fecha_entrega = '20261219' ) ).
**
**    " PASO 3: inserto las 8 filas de una vez, protegido con TRY ... CATCH.
**    TRY.
**        INSERT zpasteles_15 FROM TABLE @lt_pedidos.  " <<< CAMBIA el nombre de tu tabla
**        out->write( |Tabla preparada. Pedidos cargados: { sy-dbcnt }| ).
**
**      CATCH cx_sy_open_sql_db INTO DATA(lx_error).
**        out->write( |Error al preparar la tabla: { lx_error->get_text( ) }| ).
**    ENDTRY.
**
**    " ============================================================
**    " ZONA DE RETOS: escribe aqui debajo tus SELECT
**    " ============================================================
**
**    " Ejemplo para comprobar que todo va bien:
**    SELECT * FROM zpasteles_15 INTO TABLE @DATA(lt_todo).   " <<< CAMBIA el nombre de tu tabla
**    out->write( lt_todo ).
*        SELECT * from zpasteles_15 where id_pedido = '0003' into TABLE @DATA(lt_todo).
*        SELECT pastel , fecha_entrega from zpasteles_15 where id_pedido = '0005' into TABLE @DATA(lt_todo).
*        SELECT SINGLE precio from zpasteles_15 where id_pedido = '0007' into @DATA(lv_todo).
*                out->write( |El pedido 0007 cuesta ... euros { lv_todo } | ).
*        SELECT * from zpasteles_15 where id_pedido = '0020' into table @DATA(lt_todo).
*       if sy-subrc = 4.
*            out->WRITE( 'ERROR' ).
*        ENDIF.
*        data(lt_dato) = 0002.
*        SELECT * from zpasteles_15 where id_pedido = @lt_dato into table @DATA(lt_todo).
*        SELECT SINGLE id_pedido from zpasteles_15 where sabor = '%hocolate' into @DATA(lv_todo).
*        out->write( lv_todo ).


*        delete from zpasteles_15 where id_pedido = '0003'.
*        delete from zpasteles_15 where precio > 40.
*        delete from zpasteles_15 where fecha_entrega  < '20261125'.
*        UPDATE zpasteles_15 set precio = 35 , raciones = 12 where id_pedido = '0002'.

DATA lt_pedidos TYPE STANDARD TABLE OF zpasteles_15 WITH EMPTY KEY.

lt_pedidos = VALUE #(
  " Esta clave YA existe: se actualiza.
  ( id_pedido = '0003'  precio = 30  )
  " Esta clave es NUEVA: se inserta.
  ( id_pedido = '0011' pastel = 'Tarta de chocolate blanco' sabor = 'Chocolate'
    raciones = 12 precio = '39.00' fecha_entrega = '20261230' ) ).

    MODIFY zpasteles_15 FROM TABLE @lt_pedidos.

    SELECT * FROM zpasteles_15 ORDER by id_pedido INTO TABLE @DATA(lt_todo).   " <<< CAMBIA el nombre de tu tabla
    out->write( lt_todo ).
  ENDMETHOD.
ENDCLASS.
