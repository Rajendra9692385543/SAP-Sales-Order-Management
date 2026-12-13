
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Customer Projection View'
@Metadata.allowExtensions: true

define root view entity ZC_SO_CUSTOMER_3722
  provider contract transactional_query
  as projection on ZI_SO_CUSTOMER_3722
{
  key CustomerUUID,
      CustomerName,
      Email,
      Phone,
      City,
      Country,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt
}
