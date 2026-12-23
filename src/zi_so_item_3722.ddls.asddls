
@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Sales Order Item Interface View'

define view entity ZI_SO_ITEM_3722
  as select from zso_item_3722

  association [0..1] to ZI_SO_PRODUCT_3722 as _Product
    on $projection.ProductUUID = _Product.ProductUUID

  association to parent ZI_SO_HEADER_3722 as _SalesOrder
    on $projection.SalesOrderUUID = _SalesOrder.SalesOrderUUID

{
  key sales_order_uuid as SalesOrderUUID,
  key item_uuid        as ItemUUID,

      @ObjectModel.foreignKey.association: '_Product'
      product_uuid     as ProductUUID,

      @Semantics.quantity.unitOfMeasure: 'Unit'
      quantity         as Quantity,

      unit             as Unit,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      unit_price       as UnitPrice,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      item_amount      as ItemAmount,

      currency_code    as CurrencyCode,

      _SalesOrder,
      _Product
}
