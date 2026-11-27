@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vuelos'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcds_ejercicio_practica
    as select from /dmo/carrier as vuelo
{
    key carrier_id as identificaror,
    name            as Aerolinea
}
