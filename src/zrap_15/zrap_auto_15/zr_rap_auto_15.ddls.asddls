@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZRAP_AUTO_15'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_RAP_AUTO_15
  as select from ZRAP_AUTO_15
{
  key vehiculouuid as Vehiculouuid,
  matricula as Matricula,
  bastidor as Bastidor,
  marca as Marca,
  modelo as Modelo,
  aniofabricacion as Aniofabricacion,
  kilometros as Kilometros,
  combustible as Combustible,
  potenciacv as Potenciacv,
  @Semantics.amount.currencyCode: 'Moneda'
  precio as Precio,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  moneda as Moneda,
  estado as Estado,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt
}
