
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Item Projection View'
@Metadata.allowExtensions: true

define view entity ZC_SO_ITEM_3722
  as projection on ZI_SO_ITEM_3722
{
  key SalesOrderUUID,
  key ItemUUID,
      ProductUUID,
      @Semantics.quantity.unitOfMeasure: 'Unit'
      Quantity,
      Unit,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      UnitPrice,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      ItemAmount,
      CurrencyCode,

      _SalesOrder : redirected to parent ZC_SO_HEADER_3722,
      _Product
}
