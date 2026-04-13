@EndUserText.label: 'Projection View for Courier'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true
define root view entity Z_C_COURIER
  provider contract transactional_query
  as projection on Z_I_COURIER
{
  @Search.defaultSearchElement: true
  key ParcelId,
  @Search.defaultSearchElement: true
  ItemName,
  Sender,
  Receiver,
  Status,
  
  CreatedBy,
  CreatedAt,
  LastUpdatedBy,
  LastUpdatedAt,
  LocalLastUpdatedAt
}
