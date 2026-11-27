@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds de las marcas'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zr_rap_marca_15
  as select from zrap_marcacoche
  composition [0..*] of zr_rap_coche_15 as _coche
{
  key marca_id              as marcaid,
      nombre                as nombre,
      pais                  as pais,
      genero                as genero,
      descripcion           as descripcion,

      @Semantics.user.createdBy: true
      local_created_by      as LocalCreatedBy,

      @Semantics.systemDateTime.createdAt: true
      local_created_at      as LocalCreatedAt,

      @Semantics.user.lastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,

      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,

      _coche
}
