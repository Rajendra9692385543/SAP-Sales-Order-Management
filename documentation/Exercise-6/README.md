# Exercise 6 – Behavior Projection Definitions

## 1. Introduction

In this exercise, Behavior Projection Definitions are created for the Customer, Product, and Sales Order entities.

Behavior Projection Definitions expose the operations and associations defined in the underlying RAP Behavior Definitions to the projection layer. They determine which operations are available through the application service.

The Customer and Product entities have independent Behavior Projection Definitions. The Sales Order Header and Sales Order Item behaviors are included together in the Header Behavior Projection Definition.

## 2. Objectives

- Create Behavior Projection Definitions for Customer, Product, and Sales Order.
- Understand how projection behavior exposes operations from the underlying behavior definitions.
- Enable create, update, and delete operations where required.
- Expose the Sales Order Header and Item relationship.
- Activate and verify all Behavior Projection Definitions.

## 3. Development Steps

### Step 1: Update the CDS Projection Relationships

Before creating the Header Behavior Projection Definition, update the Header and Item projection views to redirect their associations to the corresponding projection entities.

#### 1.1 Update Sales Order Item Projection View

Open the Data Definition `ZC_SO_ITEM_3722`.

Replace the existing code with the following complete code:

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Item Projection View'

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
```

#### 1.2 Update Sales Order Header Projection View

Open the Data Definition `ZC_SO_HEADER_3722`.

Replace the existing code with the following complete code:

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Header Projection View'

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
```

Save and activate both projection views.

### Step 2: Create Customer Behavior Projection Definition

1. Open the ABAP Project in Eclipse ADT.
2. Locate the Data Definition `ZC_SO_CUSTOMER_3722`.
3. Right-click the Data Definition.
4. Select **New → Behavior Definition**.
5. Choose **Projection** as the implementation type.
6. Complete the wizard and finish creating the object.

ADT automatically generates the Behavior Projection Definition.

The generated code is:

```abap
projection;
strict ( 2 );

define behavior for ZC_SO_CUSTOMER_3722
{
  use create;
  use update;
  use delete;
}
```

Save and activate the Behavior Projection Definition.

### Step 3: Create Product Behavior Projection Definition

1. Locate the Data Definition `ZC_SO_PRODUCT_3722`.
2. Right-click the Data Definition.
3. Select **New → Behavior Definition**.
4. Choose **Projection** as the implementation type.
5. Complete the wizard and finish creating the object.

ADT automatically generates the Behavior Projection Definition.

The generated code is:

```abap
projection;
strict ( 2 );

define behavior for ZC_SO_PRODUCT_3722
{
  use create;
  use update;
  use delete;
}
```

Save and activate the Behavior Projection Definition.

### Step 4: Create Sales Order Header Behavior Projection Definition

1. Locate the Data Definition `ZC_SO_HEADER_3722`.
2. Right-click the Data Definition.
3. Select **New → Behavior Definition**.
4. Choose **Projection** as the implementation type.
5. Complete the wizard and finish creating the object.

ADT generates the initial Behavior Projection Definition. The Header and Item behavior blocks are maintained together in this definition.

Use the following complete code:

```abap
projection;
strict ( 2 );

define behavior for ZC_SO_HEADER_3722
{
  use create;
  use update;
  use delete;

  use association _Items { create; }
}

define behavior for ZC_SO_ITEM_3722
{
  use update;
  use delete;

  use association _SalesOrder;
}
```

Save and activate the Behavior Projection Definition.

**Important:** A separate Behavior Projection Definition is not created for the Item entity. Its behavior is included in the Header Behavior Projection Definition.

### Step 5: Activate and Verify the Objects

Verify that the following objects are saved and activated:

| Object | Object Name |
|---|---|
| Customer Behavior Projection | `ZC_SO_CUSTOMER_3722` |
| Product Behavior Projection | `ZC_SO_PRODUCT_3722` |
| Header Behavior Projection | `ZC_SO_HEADER_3722` |
| Updated Header Projection View | `ZC_SO_HEADER_3722` |
| Updated Item Projection View | `ZC_SO_ITEM_3722` |

Check that the Header and Item projection views contain the redirected associations and that the three Behavior Projection Definitions are active.

## 4. Expected Result

After completing this exercise:

- Customer Behavior Projection Definition is created and activated.
- Product Behavior Projection Definition is created and activated.
- Sales Order Header Behavior Projection Definition is created and activated.
- Sales Order Item behavior is included in the Header Behavior Projection Definition.
- Header and Item projection associations are redirected correctly.
- The projection layer exposes the required create, update, delete, and association operations.

## 5. Summary

In this exercise, Behavior Projection Definitions were created for Customer, Product, and Sales Order.

The Header and Item behaviors were maintained together, and the CDS projection associations were updated using redirection to connect the projection entities correctly.

These objects prepare the RAP application for the next stage: Metadata Extensions and Fiori Elements UI configuration.