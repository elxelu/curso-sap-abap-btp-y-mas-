@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vuelos'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_EJERCICIO_PRACTICA_03
    as select from /dmo/customer as clientes
{
    key customer_id as id,
    first_name as nombre,
    last_name as apellidos

}
