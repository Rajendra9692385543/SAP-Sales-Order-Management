# Exercise 2 – CDS Interface Views and Data Modeling

## 1. Introduction

In this exercise, four CDS Interface Views are created using the database tables developed in Exercise 1.

These views provide structured access to customer, product, sales order header, and sales order item data. They form the foundation of the Sales Order Management RAP application.

## 2. Objectives

- Create CDS Interface Views using ABAP Development Tools (ADT).
- Connect CDS views to existing database tables.
- Expose database fields using meaningful field aliases.
- Define amount and currency relationships using CDS annotations.
- Activate and verify all four CDS Interface Views.

## 3. Creating CDS Interface Views

### Step 1: Open the ABAP Package

Open Eclipse ADT and navigate to the development package:

`L02_EN_1 → ZRAP_SALES_ORD_3722`

Right-click the package and select:

`New → Other ABAP Repository Object`

### Step 2: Select Data Definition

In the ABAP Repository Object wizard:

1. Expand **Core Data Services**.
2. Select **Data Definition**.
3. Click Next.
4. Enter the Data Definition name and description.
5. Keep the Referenced Object field blank.
6. Click Finish.

*Selecting Data Definition from the ABAP Repository Object wizard.*

![New ABAP Repository Object - Data Definition](images/EX2-01-data-definition-creation.png)

### Step 3: Create the Four Data Definitions

Create the following four Data Definitions inside package `ZRAP_SALES_ORD_3722`.

| No. | Data Definition Name | Description | Source Database Table |
|---|---|---|---|
| 1 | `ZI_SO_CUSTOMER_3722` | Sales Order Customer Interface View | `ZSO_CUST_3722` |
| 2 | `ZI_SO_PRODUCT_3722` | Sales Order Product Interface View | `ZSO_PROD_3722` |
| 3 | `ZI_SO_HEADER_3722` | Sales Order Header Interface View | `ZSO_HEAD_3722` |
| 4 | `ZI_SO_ITEM_3722` | Sales Order Item Interface View | `ZSO_ITEM_3722` |

## 4. Customer Interface View

**Data Definition Name:** `ZI_SO_CUSTOMER_3722`

**Description:** Sales Order Customer Interface View

**Source Table:** `ZSO_CUST_3722`

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Sales Order Customer Interface View'

define view entity ZI_SO_CUSTOMER_3722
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
```

*Customer Interface View source code in Eclipse ADT.*

![Customer Interface View source code](images/EX2-03-customer-interface-view.png)

## 5. Product Interface View

**Data Definition Name:** `ZI_SO_PRODUCT_3722`

**Description:** Sales Order Product Interface View

**Source Table:** `ZSO_PROD_3722`

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Sales Order Product Interface View'

define view entity ZI_SO_PRODUCT_3722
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
```

## 6. Sales Order Header Interface View

**Data Definition Name:** `ZI_SO_HEADER_3722`

**Description:** Sales Order Header Interface View

**Source Table:** `ZSO_HEAD_3722`

```abap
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
```

## 7. Sales Order Item Interface View

**Data Definition Name:** `ZI_SO_ITEM_3722`

**Description:** Sales Order Item Interface View

**Source Table:** `ZSO_ITEM_3722`

```abap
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
```

## 8. Activating CDS Interface Views

After entering the source code for each Data Definition:

1. Save the source code using `Ctrl + S`.
2. Activate the Data Definition using `Ctrl + F3`.
3. Check the Problems view.
4. Repeat the procedure for all four Data Definitions.

## 9. Verification of Created Data Definitions

After creating the four CDS Interface Views, verify that all objects are available under:

`ZRAP_SALES_ORD_3722 → Core Data Services → Data Definitions`

The package should contain:

- `ZI_SO_CUSTOMER_3722`
- `ZI_SO_PRODUCT_3722`
- `ZI_SO_HEADER_3722`
- `ZI_SO_ITEM_3722`

*All four CDS Interface Views displayed in Eclipse ADT.*

![All four CDS Interface Views](images/EX2-02-all-interface-views.png)

## 10. Expected Result

After completing this exercise:

- Four CDS Interface Views are created.
- Each interface view uses its corresponding database table.
- Database fields are exposed through meaningful aliases.
- Amount and quantity fields include the required semantic references.
- All four Data Definitions are activated and available in the development package.

## 11. Summary

In this exercise, four CDS Interface Views were created using ABAP CDS View Entities.

These views provide structured access to customer, product, sales order header, and sales order item information.

They establish the data model foundation for the next stage of the Sales Order Management RAP application.

**Next Exercise:** Exercise 3 – CDS Projection Views.