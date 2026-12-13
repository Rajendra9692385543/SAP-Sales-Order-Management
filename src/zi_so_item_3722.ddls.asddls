@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Item Interface View'

define view entity ZI_SO_ITEM_3722
  as select from zso_item_3722
{
  key sales_order_uuid as SalesOrderUUID,
  key item_uuid        as ItemUUID,

      product_uuid     as ProductUUID,

      @Semantics.quantity.unitOfMeasure: 'Unit'
      quantity         as Quantity,

      
      unit             as Unit,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      unit_price       as UnitPrice,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      item_amount      as ItemAmount,

   
      currency_code    as CurrencyCode
}
