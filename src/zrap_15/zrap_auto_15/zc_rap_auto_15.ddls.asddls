@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZRAP_AUTO_15'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_RAP_AUTO_15
  provider contract transactional_query
  as projection on ZR_RAP_AUTO_15
  association [1..1] to ZR_RAP_AUTO_15 as _BaseEntity on $projection.Vehiculouuid = _BaseEntity.Vehiculouuid
{
  key Vehiculouuid,
  Matricula,
  Bastidor,
  Marca,
  Modelo,
  Aniofabricacion,
  Kilometros,
  @Consumption.valueHelpDefinition: [
  {
    entity: {
      name: 'ZI_auto_15',
      element: 'Combustible'
    }
  }
]

  Combustible,
  Potenciacv,
  @Semantics: {
    amount.currencyCode: 'Moneda'
  }
  Precio,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Moneda,
    @Consumption.valueHelpDefinition: [
  {
    entity: {
      name: 'ZI_AUTO_ESTADO_15',
      element: 'Estado'
    }
  }
]
  Estado,
  @Semantics: {
    user.createdBy: true
  }
  LocalCreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  LocalCreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LocalLastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  _BaseEntity
}
