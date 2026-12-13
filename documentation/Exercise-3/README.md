# Exercise 3 – CDS Associations and Compositions

## 1. Introduction

In this exercise, the existing CDS Interface Views created in Exercise 2 were enhanced with associations and compositions to establish relationships between Customers, Products, Sales Order Headers, and Sales Order Items.

The Sales Order Header was defined as the Root Entity, while Sales Order Items were connected to it as child entities.

## 2. Objectives

- Define the Sales Order Header as a Root View Entity.
- Establish an association between Sales Order Header and Customer.
- Create a composition between Sales Order Header and Sales Order Items.
- Establish a parent association between Sales Order Item and Sales Order Header.
- Create an association between Sales Order Item and Product.
- Activate and verify the updated CDS Interface Views.

## 3. Development Steps

### Step 1: Update the Sales Order Header Interface View

1. Open Eclipse ADT.
2. Navigate to package `ZRAP_SALES_ORD_3722`.
3. Open the Data Definition `ZI_SO_HEADER_3722`.
4. Replace the existing code with the following complete source code.

**File: `ZI_SO_HEADER_3722`**

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Sales Order Header Interface View'

define root view entity ZI_SO_HEADER_3722
  as select from zso_head_3722

  association [0..1] to ZI_SO_CUSTOMER_3722 as _Customer
    on $projection.CustomerUUID = _Customer.CustomerUUID

  composition [0..*] of ZI_SO_ITEM_3722 as _Items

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
      local_last_changed_at as LocalLastChangedAt,

      _Customer,
      _Items
}
```

5. Save the file using `Ctrl + S`.

**Explanation:**

- `define root view entity` identifies the Sales Order Header as the Root Entity.
- `_Customer` establishes the association with the Customer Interface View.
- `_Items` establishes a composition with Sales Order Items.
- `[0..1]` represents the Customer association cardinality.
- `[0..*]` allows a Sales Order Header to contain multiple Sales Order Items.

### Step 2: Update the Sales Order Item Interface View

1. Open the Data Definition `ZI_SO_ITEM_3722`.
2. Replace the existing code with the following complete source code.

**File: `ZI_SO_ITEM_3722`**

```abap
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
```

3. Save the file using `Ctrl + S`.

**Explanation:**

- `_SalesOrder` establishes the parent association with the Sales Order Header.
- `association to parent` identifies the Sales Order Header as the parent of the Item entity.
- `_Product` connects the Sales Order Item to the Product Interface View.
- The quantity and amount annotations provide unit and currency reference information.

### Step 3: Activate the Updated CDS Views

Activate the updated CDS views in the following order:

1. Open `ZI_SO_ITEM_3722`.
2. Press `Ctrl + F3`.
3. Verify that activation completes successfully.
4. Open `ZI_SO_HEADER_3722`.
5. Press `Ctrl + F3`.
6. Verify that activation completes successfully.

Check the Problems tab to confirm that no activation errors remain.

### Step 4: Verify the CDS Relationships

After successful activation, verify the following relationships:

| Source Entity | Relationship | Target Entity |
|---|---|---|
| Sales Order Header | Association | Customer |
| Sales Order Header | Composition | Sales Order Item |
| Sales Order Item | Parent Association | Sales Order Header |
| Sales Order Item | Association | Product |

## 4. Expected Result

After completing this exercise:

- The Sales Order Header is defined as a Root View Entity.
- The Customer association is available in the Header Interface View.
- The Header contains a composition with Sales Order Items.
- The Item Interface View has a parent association to the Header.
- The Item Interface View contains a Product association.
- Both updated CDS Interface Views are activated successfully.

## 5. Summary

In this exercise, associations and compositions were added to the existing CDS Interface Views to establish the relationships required for the Sales Order Management application.

The Sales Order Header was configured as the Root Entity, and Sales Order Items were connected as child entities through a composition and parent association.

Customer and Product associations were also established.

These changes prepare the CDS data model for the next stage of development: RAP Behavior Definitions.