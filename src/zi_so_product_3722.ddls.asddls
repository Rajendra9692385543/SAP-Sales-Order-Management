@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Product Interface View'

define root view entity ZI_SO_PRODUCT_3722
  as select from zso_prod_3722
{
  key product_uuid as ProductUUID,

      product_name as ProductName,
      description  as Description,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      unit_price   as UnitPrice,

      
      currency_code as CurrencyCode,

      
      unit          as Unit,

      created_by    as CreatedBy,
      created_at    as CreatedAt,
      last_changed_by as LastChangedBy,
      last_changed_at as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt
}
