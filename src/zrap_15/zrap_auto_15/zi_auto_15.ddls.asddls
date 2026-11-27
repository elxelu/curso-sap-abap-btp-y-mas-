@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ayuda para el motor '
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_auto_15 as select from DDCDS_CUSTOMER_DOMAIN_VALUE
(
     p_domain_name: 'ZD_COMBUSTIBLE_15' 
) as Valores

  left outer join DDCDS_CUSTOMER_DOMAIN_VALUE_T(
    p_domain_name: 'ZD_COMBUSTIBLE_15'
  ) as Textos

    on  Textos.domain_name    = Valores.domain_name
    and Textos.value_position = Valores.value_position
    and Textos.language       = $session.system_language

{
  @ObjectModel.text.element: ['Descripcion']
  key Valores.value_low as Combustible,

  @Semantics.text: true
  Textos.text as Descripcion
}
