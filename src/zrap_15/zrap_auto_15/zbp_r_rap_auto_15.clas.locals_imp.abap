CLASS LHC_ZR_RAP_AUTO_15 DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrRapAuto15
        RESULT result,
      EstadoInicial FOR DETERMINE ON MODIFY " Empieza con el estado disponible D
            keys FOR ZrRapAuto15~EstadoInicial,
      ValidarPrecio FOR VALIDATE ON SAVE " comprueba que el precio siempre es positivo
            keys FOR ZrRapAuto15~ValidarPrecio,
      monedaeuro FOR DETERMINE ON MODIFY
            keys FOR ZrRapAuto15~monedaeuro,
      DuplicarPrecio FOR MODIFY
            keys FOR ACTION ZrRapAuto15~DuplicarPrecio RESULT result,
      aplicardescuento FOR MODIFY
            keys FOR ACTION ZrRapAuto15~aplicardescuento RESULT result,
      Reservar FOR MODIFY
            keys FOR ACTION ZrRapAuto15~Reservar RESULT result.


ENDCLASS.

CLASS LHC_ZR_RAP_AUTO_15 IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD EstadoInicial.
  READ ENTITIES OF zr_rap_auto_15
        IN LOCAL MODE
        ENTITY ZrRapauto15
        FIELDS ( Estado )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_autos).

    LOOP AT lt_autos INTO DATA(ls_auto).

      IF ls_auto-Estado IS INITIAL.

        MODIFY ENTITIES OF zr_rap_auto_15
          IN LOCAL MODE
          ENTITY ZrRapauto15
          UPDATE FIELDS ( Estado )
          WITH VALUE #(
            (
              %tky   = ls_auto-%tky
              Estado = 'D'
            )
          ).

      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD ValidarPrecio.

    READ ENTITIES OF zr_rap_auto_15
        IN LOCAL MODE
        ENTITY ZrRapauto15
        FIELDS ( precio )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_autos).

    LOOP AT lt_autos INTO DATA(ls_auto).
        " Limpiar el error anterior
      APPEND VALUE #(
        %tky        = ls_auto-%tky
        %state_area = 'VALIDAR_Precio'
      ) TO reported-ZrRapauto15.


        IF ls_auto-precio < 0.

        " Aquí rechazaremos el registro
        APPEND VALUE #(
          %tky = ls_auto-%tky
        ) TO failed-ZrRapauto15.

        " Informaremos al usuario
        APPEND VALUE #(
          %tky = ls_auto-%tky
          %state_area = 'VALIDAR_Precio'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'El precio no puede ser negativo'
          )
          %element-Precio = if_abap_behv=>mk-on
        ) TO reported-ZrRapauto15.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.




  METHOD monedaeuro.
    READ ENTITIES OF zr_rap_auto_15
        IN LOCAL MODE
        ENTITY ZrRapauto15
        FIELDS ( Moneda )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_autos).

    LOOP AT lt_autos INTO DATA(ls_auto).

      IF ls_auto-Moneda IS INITIAL.

        MODIFY ENTITIES OF zr_rap_auto_15
          IN LOCAL MODE
          ENTITY ZrRapauto15
          UPDATE FIELDS ( Moneda )
          WITH VALUE #(
            (
              %tky   = ls_auto-%tky
              Moneda = 'EUR'
            )
          ).

      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD DuplicarPrecio.
  READ ENTITIES OF zr_rap_auto_15
        IN LOCAL MODE
        ENTITY ZrRapauto15
        FIELDS ( precio )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_autos).

    MODIFY ENTITIES OF zr_rap_auto_15
          IN LOCAL MODE
          ENTITY ZrRapauto15
          UPDATE FIELDS ( precio )
          WITH VALUE #(
          FOR ls_auto IN lt_autos
            (
              %tky   = ls_auto-%tky
              precio = ls_auto-precio * 2
            )
          )
       FAILED DATA(lt_failed)        " Tabla de fallidos
      REPORTED DATA(lt_reported).   " Tabla de mensaje

          " Ini - Modo doble lectura - Recomendado
    READ ENTITIES OF zr_rap_auto_15
      IN LOCAL MODE
      ENTITY ZrRapauto15
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_resultado). " Antes era lt_molino

    result = VALUE #(
        FOR ls_auto IN lt_resultado
        (
          %tky   = ls_auto-%tky
          %param = ls_auto
        )
        ).
    " Fin - Modo doble lectura - Recomendado

  ENDMETHOD.

  METHOD aplicardescuento.
    READ ENTITIES OF zr_rap_auto_15
        IN LOCAL MODE
        ENTITY ZrRapauto15
        FIELDS ( precio )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_autos).

    MODIFY ENTITIES OF zr_rap_auto_15
          IN LOCAL MODE
          ENTITY ZrRapauto15
          UPDATE FIELDS ( precio )
          WITH VALUE #(
          FOR ls_auto IN lt_autos
            (
              %tky   = ls_auto-%tky
              precio = ls_auto-Precio * ( 9 / 10 )
            )
          )
       FAILED DATA(lt_failed)        " Tabla de fallidos
      REPORTED DATA(lt_reported).   " Tabla de mensaje

          " Ini - Modo doble lectura - Recomendado
    READ ENTITIES OF zr_rap_auto_15
      IN LOCAL MODE
      ENTITY ZrRapauto15
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_resultado). " Antes era lt_molino

    result = VALUE #(
        FOR ls_auto IN lt_resultado
        (
          %tky   = ls_auto-%tky
          %param = ls_auto
        )
        ).
    " Fin - Modo doble lectura - Recomendado
  ENDMETHOD.

  METHOD Reservar.
    READ ENTITIES OF zr_rap_auto_15
        IN LOCAL MODE
        ENTITY ZrRapauto15
        FIELDS ( Estado )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_autos).

    LOOP AT lt_autos INTO DATA(ls_auto).

      IF ls_auto-Estado = 'D'.
       MODIFY ENTITIES OF zr_rap_auto_15
          IN LOCAL MODE
          ENTITY ZrRapauto15
          UPDATE FIELDS ( estado )
          WITH VALUE #(
            (
              %tky   = ls_auto-%tky
              estado = 'R'
            )
          ).
       else.
        APPEND VALUE #(
          %tky = ls_auto-%tky
        ) TO failed-ZrRapauto15.

        " Informaremos al usuario
        APPEND VALUE #(
          %tky = ls_auto-%tky
          %state_area = 'Reservar'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'El vehiculo no esta disponible para reserva'
          )
          %element-Precio = if_abap_behv=>mk-on
        ) TO reported-ZrRapauto15.
       ENDIF.
     ENDLOOP.
  ENDMETHOD.

ENDCLASS.
