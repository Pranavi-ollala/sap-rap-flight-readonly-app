@AbapCatalog.sqlViewName: 'ZI_CONNECT_DATA'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Connection data'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
    }
    @Search.searchable: true
define view ZI_Connection_PO as select from /dmo/connection  as Connection
association [1..*] to ZI_FLIGHT_TECH_INFO as _Flight on $projection.CarrierId = _Flight.CarrierId and $projection.ConnectionId = _Flight.ConnectionId
association [1] to ZI_CARRIER_INFO as _Carrier on $projection.CarrierId = _Carrier.CarrierId
{
    @ObjectModel.text.association: '_Carrier'
    key carrier_id as CarrierId,
    key connection_id as ConnectionId,
    airport_from_id as AirportFromId,
    airport_to_id as AirportToId,
    departure_time as DepartureTime,
    arrival_time as ArrivalTime,
    @Semantics.quantity.unitOfMeasure: 'DistanceUnit'
    distance as Distance,
    distance_unit as DistanceUnit,
    _Flight,
    _Carrier
}
