
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Header Projection View'
@Metadata.allowExtensions: true
define root view entity ZC_SO_HEADER_3722
  provider contract transactional_query
  as projection on ZI_SO_HEADER_3722
{
  key SalesOrderUUID,
      CustomerUUID,
      OrderDate,
      Status,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      TotalAmount,
      CurrencyCode,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Customer,
      _Items : redirected to composition child ZC_SO_ITEM_3722
}
