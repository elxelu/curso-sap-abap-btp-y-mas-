@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds de los coches'
@Metadata.ignorePropagatedAnnotations: true
define view entity zr_rap_coche_15
  as select from zrap_coche_15
  association to parent ZR_RAP_marca_15 as _marca on $projection.marcaId = _marca.marcaId
{
  key coche_id              as cocheid,

      marca_id              as marcaid,
      nombre                as nombre,
      tipo                  as tipo,
      precio                as precio,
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
      _marca // Make association public
}
