@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Courier'
define root view entity Z_I_COURIER
  as select from zcourier_t
{
  key parcel_id         as ParcelId,
  item_name             as ItemName,
  sender                as Sender,
  receiver              as Receiver,
  status                as Status,
  
  created_by            as CreatedBy,
  created_at            as CreatedAt,
  last_updated_by       as LastUpdatedBy,
  last_updated_at       as LastUpdatedAt,
  local_last_updated_at as LocalLastUpdatedAt
}
