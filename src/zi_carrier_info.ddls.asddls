@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flight Carrier Information'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_CARRIER_INFO as select from /dmo/carrier
{
    key carrier_id as CarrierId,
    @Search.defaultSearchElement: true
    @Semantics.text: true
    @Search.fuzzinessThreshold: 0.9
    name as Name,
    currency_code as CurrencyCode
}
