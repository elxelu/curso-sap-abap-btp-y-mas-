CLASS zcl_logicaempleado DEFINITION
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor IMPORTING iv_nombre          TYPE zde_practico_nombre
                                  iv_apellido        TYPE zde_practico_apellido
                                  iv_telefono        TYPE zde_practico_telefono
                                  iv_experencia      TYPE i
                                  iv_certificaciones TYPE i.

    METHODS cal_sueldo RETURNING VALUE(rv_sueldo)   TYPE zde_practico_sueldo.

    METHODS id_emleado RETURNING VALUE(rv_id_empleado) TYPE zde_practico_idemple.

    METHODS nuevoempleado IMPORTING iv_nombre         TYPE zde_practico_nombre
                                    iv_apellido       TYPE zde_practico_apellido
                                    iv_telefono       TYPE zde_practico_telefono
                          RETURNING VALUE(rv_mensaje) TYPE string.

    METHODS modificarempleado IMPORTING iv_idempleado     TYPE zde_practico_idemple
                              RETURNING VALUE(rv_mensaje) TYPE string.

    METHODS consurtaempleado IMPORTING iv_idempleado     TYPE zde_practico_idemple
                                RETURNING VALUE(rv_empleado) TYPE ztab_usuario_jl.

    METHODS consultarn IMPORTING iv_numero TYPE zde_practico_idemple
                                RETURNING VALUE(rv_empleado) TYPE ztab_usuario_jl.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA: mv_nombre          TYPE zde_practico_nombre,
          mv_apellido        TYPE zde_practico_apellido,
          mv_telefono        TYPE zde_practico_telefono,
          mv_experencia      TYPE i,
          mv_certificaciones TYPE i.
ENDCLASS.



CLASS zcl_logicaempleado IMPLEMENTATION.
  METHOD constructor.
    mv_nombre = iv_nombre.
    mv_apellido = iv_apellido.
    mv_telefono = iv_telefono.
    mv_experencia = iv_experencia.
    mv_certificaciones = iv_certificaciones.
  ENDMETHOD.

  METHOD cal_sueldo.
    rv_sueldo = 1000 + ( mv_certificaciones * 50 ) + ( mv_experencia * 100 ).

  ENDMETHOD.

  METHOD id_emleado.
    DATA idultimo TYPE zde_practico_idemple.
    SELECT MAX( id_empleado ) FROM ztab_usuario_jl INTO @idultimo.

    IF idultimo IS INITIAL.
      rv_id_empleado = 1.
    ELSE.
      rv_id_empleado = idultimo + 1.
    ENDIF.
  ENDMETHOD.

  METHOD nuevoempleado.
    DATA: idempleado TYPE zde_practico_idemple,
          sueldo     TYPE zde_practico_sueldo.
    sueldo = cal_sueldo( ).
    idempleado = id_emleado( ).
    DATA nuevoempleado TYPE ztab_usuario_jl.
    nuevoempleado-id_empleado = idempleado.
    nuevoempleado-nombre      = mv_nombre.
    nuevoempleado-apellido    = mv_apellido.
    nuevoempleado-telefono        = mv_telefono.
    nuevoempleado-sueldo          = sueldo.

    INSERT ztab_usuario_jl FROM @nuevoempleado.

    IF sy-subrc = 0.
      rv_mensaje =  |empleado insertado. Filas afectadas: { sy-dbcnt }| .
    ELSE.
      rv_mensaje = |No se pudo insertar. sy-subrc = { sy-subrc }| .
    ENDIF.

  ENDMETHOD.

  METHOD modificarempleado.
    DATA idmodificar TYPE ztab_usuario_jl.
    SELECT * FROM ztab_usuario_jl WHERE id_empleado = @iv_idempleado INTO @idmodificar.
    ENDSELECT.
    DATA sueldo     TYPE zde_practico_sueldo.
    sueldo = cal_sueldo( ).

    idmodificar-nombre      = mv_nombre.
    idmodificar-apellido    = mv_apellido.
    idmodificar-telefono        = mv_telefono.
    idmodificar-sueldo          = sueldo.
    UPDATE ztab_usuario_jl SET
        nombre = @idmodificar-nombre,
        apellido = @idmodificar-apellido,
        telefono = @idmodificar-telefono,
        sueldo = @idmodificar-sueldo
        WHERE id_empleado = @iv_idempleado.

    IF sy-subrc = 0.
      rv_mensaje =  |empleado insertado. Filas afectadas: { sy-dbcnt }| .
    ELSE.
      rv_mensaje = |No se pudo insertar. sy-subrc = { sy-subrc }| .
    ENDIF.
  ENDMETHOD.

  METHOD consurtaempleado.
    DATA idconsultar TYPE ztab_usuario_jl.
    IF iv_idempleado <> 0.
        SELECT * FROM ztab_usuario_jl WHERE id_empleado = @iv_idempleado  INTO @rv_empleado.
    ENDSELECT.
    ELSE.
        SELECT * FROM ztab_usuario_jl  INTO @rv_empleado.
        ENDSELECT.
    ENDIF.
  ENDMETHOD.

  METHOD consultarn.
        SELECT * FROM ztab_usuario_jl WHERE id_empleado <= @iv_numero ORDER BY id_empleado INTO @rv_empleado.
    ENDSELECT.
  ENDMETHOD.

ENDCLASS.
