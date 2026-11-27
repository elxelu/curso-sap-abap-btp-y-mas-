CLASS zcl_aeronave_15 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    data c_intervalo_revision TYPE i.
    DATA c_umbral_aviso TYPE i.
    DATA c_coste_hora_base TYPE i.

    METHODS constructor importing   iv_matricula type string iv_modelo type string iv_horas_totales type i DEFAULT 0
                                    iv_horas_desde_revision type i DEFAULT 0.

    METHODS registrar_vuelo iMPORTING iv_horas TYPE i
                            RETURNING VALUE(rv_ok) TYPE abap_boolean.
     methods obtener_estado_revision RETURNINg value(rv_estado) TYPE string.
    METHODS registrar_vuelos_programados  IMPORTING iv_vuelos type i iv_horas_por_vuelo TYPE i.

  PROTECTED SECTION.
  DATA matricula TYPE string.
  DATA modelo TYPE string.

  PRIVATE SECTION.
  DATA horas_totales TYPE i.
  DATA horas_desde_revision TYPE i.
  class-DATA total_aeronaves TYPE i.
ENDCLASS.



CLASS ZCL_AERONAVE_15 IMPLEMENTATION.


  METHOD constructor.

  ENDMETHOD.


  METHOD registrar_vuelo.

*Devuelve falso si iv_horas es 0 o negativo, o si las horas desde revisión ya alcanzan el intervalo.
*En otro caso suma las horas a ambos contadores y devuelve verdadero. Un vuelo iniciado por debajo del límite se acepta aunque lo supere
if iv_horas >= 0.
    rv_ok = abap_false.
else.
horas_desde_revision = 0.
horas_totales = 0.
 rv_ok = abap_true.
endif.

 return rv_ok.

  ENDMETHOD.


  METHOD registrar_vuelos_programados.
do  iv_vuelos TIMES.

ENDDO.

  ENDMETHOD.


  METHOD obtener_estado_revision.

  ENDMETHOD.
ENDCLASS.
