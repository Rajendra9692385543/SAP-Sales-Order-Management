@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Product Projection View'
@Metadata.allowExtensions: true
define root view entity ZC_SO_PRODUCT_3722
  provider contract transactional_query
  as projection on ZI_SO_PRODUCT_3722
{
  key ProductUUID,
      ProductName,
      Description,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      UnitPrice,
      CurrencyCode,
      Unit,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt
}
