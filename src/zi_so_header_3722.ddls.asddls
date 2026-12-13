@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Header Interface View'

define view entity ZI_SO_HEADER_3722
  as select from zso_head_3722
{
  key sales_order_uuid as SalesOrderUUID,

      customer_uuid    as CustomerUUID,
      order_date       as OrderDate,
      status           as Status,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_amount     as TotalAmount,

      
      currency_code    as CurrencyCode,

      created_by       as CreatedBy,
      created_at       as CreatedAt,
      last_changed_by  as LastChangedBy,
      last_changed_at  as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt
}
