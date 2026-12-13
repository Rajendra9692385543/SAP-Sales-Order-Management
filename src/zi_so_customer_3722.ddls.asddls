@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Customer Interface View'

define root view entity ZI_SO_CUSTOMER_3722
  as select from zso_cust_3722
{
  key customer_uuid as CustomerUUID,

      customer_name as CustomerName,
      email         as Email,
      phone         as Phone,
      city          as City,
      country       as Country,

      created_by    as CreatedBy,
      created_at    as CreatedAt,
      last_changed_by as LastChangedBy,
      last_changed_at as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt
}
