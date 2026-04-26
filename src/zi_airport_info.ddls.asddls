@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Airport Information for Flights'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_AIRPORT_INFO as select from /dmo/airport
{
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7
    key airport_id as AirportId,
    name as Name,
    city as City,
    country as Country
}
