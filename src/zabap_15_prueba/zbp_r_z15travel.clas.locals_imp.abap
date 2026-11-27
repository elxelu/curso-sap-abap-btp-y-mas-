CLASS LHC_ZR_Z15TRAVEL DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrZ15travel
        RESULT result,
      setInitialStatus FOR DETERMINE ON SAVE
            keys FOR ZrZ15travel~setInitialStatus.
ENDCLASS.

CLASS LHC_ZR_Z15TRAVEL IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD setInitialStatus.

 READ ENTITIES OF zr_z15travel
    IN LOCAL MODE
    ENTITY ZrZ15travel
    FIELDS ( status )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_molinos).

     " 2. Recorrer los registros
  LOOP AT lt_molinos INTO DATA(ls_molino).

    " 3. Comprobar si el estado está vacío
    IF ls_molino-Status IS INITIAL.

      " 4. Asignar el estado por defecto
      MODIFY ENTITIES OF ZR_z15travel
        IN LOCAL MODE
        ENTITY ZrZ15travel
        UPDATE FIELDS ( status )
        WITH VALUE #(
          (
            %tky   = ls_molino-%tky
            Status = 'N'
          )
        ).

    ENDIF.

  ENDLOOP.

  ENDMETHOD.

ENDCLASS.
