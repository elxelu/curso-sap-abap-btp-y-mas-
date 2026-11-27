@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vuelos'
@Metadata.ignorePropagatedAnnotations: true
define view entity zds_ejercicio_practica_02
  as select from /dmo/flight
{
  key carrier_id     as Identificador,
  key connection_id  as Conexion,
  key flight_date    as Fecha_Vuelo,
      @Semantics.amount.currencyCode : 'Moneda'
      price          as Precio,
      currency_code  as Moneda,
      plane_type_id  as Tipo_Avion,
      seats_max      as Asientos_Max,
      seats_occupied as Asientos_Ocu
      
}
where
  price < 3000
