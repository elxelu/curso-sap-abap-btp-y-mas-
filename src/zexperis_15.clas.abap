CLASS zexperis_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZEXPERIS_15 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*    DATA fila TYPE i.
*    DATA butaca TYPE i.
*    DATA total TYPE i.
*    DATA conta TYPE i.
*    conta = 0.
*    fila = 4.
*    butaca = 5.
*    total = 0.
*    DO fila TIMES.
*      DO butaca TIMES.
*        IF conta < 1.
*          total = total + 12.
*        elseif conta < 3.
*          total = total + 9.
*        elseif conta eq 3.
*            total = total + 6.
*        ENDIF.
*      ENDDO.
*      total = total - 4.
*      conta = conta + 1.
*    ENDDO.
*      out->write( |Esta es la recudacion total: { total }| ).

***DATA dias TYPE i.
***data litros type i.
***
***litros = 500.
***dias = 0.
***
***while litros > 100.
***dias += 1.
***if dias mod 7 = 0.
***CONTINUE.
***ENDIF.
***litros -= 30.
***out->write( |Litros: { litros }| ).
***endwhile.
***
***out->write( |Dias: { dias }| ).
***out->write( |Litros final: { litros }| ).

types: BEGIN OF ty_hora,
       hora type i,
       minutos type i,
       segundos type i,
       end of ty_hora.

DATA ls_hora TYPE ty_hora.
ls_hora-hora = 08.
ls_hora-minutos = 56.
ls_hora-segundos = 17.

*control + shift +a para abrir el buscador
* boto derecho show in explore para saber donde esta
*boto derecho change package assigment

*una estrucura es unidimensional (solo tiene campos es como una sola linea con campos
*una tabla es bidimensional tiene varias filas todas con los mismos campos
    ENDMETHOD.
ENDCLASS.
