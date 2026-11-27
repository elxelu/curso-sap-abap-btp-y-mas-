@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZRAP_MOLINO_15'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_RAP_MOLINO_15
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_RAP_MOLINO_15
  association [1..1] to ZR_RAP_MOLINO_15 as _BaseEntity on $projection.MOLINOID = _BaseEntity.MOLINOID
{
  key MolinoID,
  Nombre,
  Fabricante,
  Modelo,
  Ubicacion,
  PotenciaKw,
  AlturaM,
  FechaInst,
  Estado,
  Responsable,
  CodigoInterno,
  Observaciones,
  @Semantics: {
    User.Createdby: true
  }
  LocalCreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  LocalCreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
