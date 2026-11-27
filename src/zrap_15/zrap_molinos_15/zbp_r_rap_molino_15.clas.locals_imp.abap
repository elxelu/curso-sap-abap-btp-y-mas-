CLASS LHC_ZR_RAP_MOLINO_15 DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrRapMolino15
        RESULT result,
      ValidarPotencia FOR VALIDATE ON SAVE
            keys FOR ZrRapMolino15~ValidarPotencia,
      Validarfecha FOR VALIDATE ON SAVE
            keys FOR ZrRapMolino15~Validarfecha,
      AsignarEstado FOR DETERMINE ON SAVE
            keys FOR ZrRapMolino15~AsignarEstado,
      MultiplicarPotencia FOR MODIFY
            keys FOR ACTION ZrRapMolino15~MultiplicarPotencia result result.
ENDCLASS.

CLASS LHC_ZR_RAP_MOLINO_15 IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.

  METHOD ValidarPotencia.
 READ ENTITIES OF ZR_RAP_MOLINO_15
    IN LOCAL MODE
    ENTITY ZrRapMolino15
    FIELDS ( PotenciaKw )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_molinos).

  LOOP AT lt_molinos INTO DATA(ls_molino).

APPEND VALUE #( %tky = ls_molino-%tky
                    %state_area = 'VALIDAR_POTENCIA' ) TO reported-ZrRapMolino15. " limpia los errores cuando deja de detectarlos
    IF ls_molino-PotenciaKw < 0.

      " Aquí rechazaremos el registro

      APPEND VALUE #(
  %tky = ls_molino-%tky
) TO failed-ZrRapMolino15.



APPEND VALUE #(
  %tky = ls_molino-%tky
  %state_area = 'VALIDAR_POTENCIA'
  %msg = new_message_with_text(
    severity = if_abap_behv_message=>severity-error
    text = 'La potencia no puede ser negativa'
  )
  %element-PotenciaKw = if_abap_behv=>mk-on
) TO reported-ZrRapMolino15.

    ENDIF.

  ENDLOOP.
  ENDMETHOD.

  METHOD Validarfecha.
   READ ENTITIES OF ZR_RAP_MOLINO_15
    IN LOCAL MODE
    ENTITY ZrRapMolino15
    FIELDS ( FechaInst )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_molinos).

    LOOP AT lt_molinos INTO DATA(ls_molino).

APPEND VALUE #( %tky = ls_molino-%tky
                    %state_area = 'VALIDAR_FECHA' ) TO reported-ZrRapMolino15. " limpia los errores cuando deja de detectarlos

    IF ls_molino-FechaInst < sy-datum.

      " Aquí rechazaremos el registro

      APPEND VALUE #(
  %tky = ls_molino-%tky
) TO failed-ZrRapMolino15.

APPEND VALUE #(
  %tky = ls_molino-%tky
  %state_area = 'VALIDAR_FECHA'
  %msg = new_message_with_text(
    severity = if_abap_behv_message=>severity-error
    text = 'La fecha no puede ser anterior al dia de hoy'
  )
  %element-PotenciaKw = if_abap_behv=>mk-on
) TO reported-ZrRapMolino15.

    ENDIF.

  ENDLOOP.

  ENDMETHOD.

  METHOD AsignarEstado.
    READ ENTITIES OF ZR_RAP_MOLINO_15
    IN LOCAL MODE
    ENTITY ZrRapMolino15
    FIELDS ( Estado )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_molinos).

     " 2. Recorrer los registros
  LOOP AT lt_molinos INTO DATA(ls_molino).

    " 3. Comprobar si el estado está vacío
    IF ls_molino-Estado IS INITIAL.

      " 4. Asignar el estado por defecto
      MODIFY ENTITIES OF ZR_RAP_MOLINO_15
        IN LOCAL MODE
        ENTITY ZrRapMolino15
        UPDATE FIELDS ( Estado )
        WITH VALUE #(
          (
            %tky   = ls_molino-%tky
            Estado = 'Operativo'
          )
        ).

    ENDIF.

  ENDLOOP.

  ENDMETHOD.

  METHOD MultiplicarPotencia.
   " 1. Leer la potencia actual
  READ ENTITIES OF ZR_RAP_MOLINO_15
    IN LOCAL MODE
    ENTITY ZrRapMolino15
    FIELDS ( PotenciaKw )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_molinos).

  " 2. Recorrer los aerogeneradores
  LOOP AT lt_molinos INTO DATA(ls_molino).

    " 3. Multiplicar la potencia por tres
    DATA(lv_nueva_potencia) = ls_molino-PotenciaKw * 3.

    " 4. Actualizar la potencia
    MODIFY ENTITIES OF ZR_RAP_MOLINO_15
      IN LOCAL MODE
      ENTITY ZrRapMolino15
      UPDATE FIELDS ( PotenciaKw )
      WITH VALUE #(
        (
          %tky = ls_molino-%tky
          PotenciaKw = lv_nueva_potencia
        )
      ).

  ENDLOOP.
  ENDMETHOD.

ENDCLASS.
