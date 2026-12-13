# Exercise 5 – CDS Projection Views

## 1. Introduction

In this exercise, CDS Projection Views are created for the Sales Order Management application using Eclipse ADT.

Projection Views expose the required fields and associations from the interface views to the application layer. They provide a structured view of the underlying business entities and prepare them for integration with the RAP application and Fiori Elements.

Four projection views are created for Customer, Product, Sales Order Header, and Sales Order Item.

## 2. Objectives

- Create CDS Projection Views for all four business entities.
- Connect each projection view to its corresponding interface view.
- Expose the required fields from the interface views.
- Expose relevant associations and compositions.
- Maintain the parent-child relationship between Sales Order Header and Sales Order Item.
- Activate all projection views successfully.

## 3. Development Steps

### Step 1: Create Customer Projection View

In Eclipse ADT:

1. Open the package `ZRAP_SALES_ORD_3722`.
2. Right-click the package.
3. Select **New → Other ABAP Repository Object**.
4. Select **Core Data Services → Data Definition**.
5. Click **Next**.

Enter the following details:

| Field | Value |
|---|---|
| Name | ZC_SO_CUSTOMER_3722 |
| Description | Sales Order Customer Projection View |
| Package | ZRAP_SALES_ORD_3722 |

Click **Finish**.

Open `ZC_SO_CUSTOMER_3722` and replace the complete generated template with:

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Customer Projection View'

define root view entity ZC_SO_CUSTOMER_3722
  provider contract transactional_query
  as projection on ZI_SO_CUSTOMER_3722
{
  key CustomerUUID,
      CustomerName,
      Email,
      Phone,
      City,
      Country,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt
}
```

Save the Data Definition using `Ctrl + S` and activate it using `Ctrl + F3`.

### Step 2: Create Product Projection View

Create another Data Definition in the same package.

Enter the following details:

| Field | Value |
|---|---|
| Name | ZC_SO_PRODUCT_3722 |
| Description | Sales Order Product Projection View |
| Package | ZRAP_SALES_ORD_3722 |

Click **Finish**.

Open `ZC_SO_PRODUCT_3722` and replace the complete generated template with:

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Product Projection View'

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
```

Save using `Ctrl + S` and activate using `Ctrl + F3`.

### Step 3: Create Sales Order Header Projection View

Create another Data Definition in the same package.

Enter the following details:

| Field | Value |
|---|---|
| Name | ZC_SO_HEADER_3722 |
| Description | Sales Order Header Projection View |
| Package | ZRAP_SALES_ORD_3722 |

Click **Finish**.

Open `ZC_SO_HEADER_3722` and replace the complete generated template with:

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
      _Items
}
```

Save using `Ctrl + S` and activate using `Ctrl + F3`.

The Header Projection View exposes:

- `_Customer`: Association with the Customer entity.
- `_Items`: Composition with the Sales Order Item entity.

These relationships allow the application to access customer information and related order items through the Sales Order Header.

### Step 4: Create Sales Order Item Projection View

Create another Data Definition in the same package.

Enter the following details:

| Field | Value |
|---|---|
| Name | ZC_SO_ITEM_3722 |
| Description | Sales Order Item Projection View |
| Package | ZRAP_SALES_ORD_3722 |

Click **Finish**.

Open `ZC_SO_ITEM_3722` and replace the complete generated template with:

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

      _SalesOrder,
      _Product
}
```

Save using `Ctrl + S` and activate using `Ctrl + F3`.

The Item Projection View exposes:

- `_SalesOrder`: Association with the parent Sales Order Header.
- `_Product`: Association with the Product entity.

**Important:** The Item Projection View is a child entity, so it uses `define view entity` rather than `define root view entity`.

### Step 5: Verify All Projection Views

After creating the four Data Definitions, check that all projection views are available inside the package `ZRAP_SALES_ORD_3722`.

Verify the following:

| Projection View | Interface View | Entity Type |
|---|---|---|
| ZC_SO_CUSTOMER_3722 | ZI_SO_CUSTOMER_3722 | Root |
| ZC_SO_PRODUCT_3722 | ZI_SO_PRODUCT_3722 | Root |
| ZC_SO_HEADER_3722 | ZI_SO_HEADER_3722 | Root |
| ZC_SO_ITEM_3722 | ZI_SO_ITEM_3722 | Child |

Confirm that all four Data Definitions have been saved and activated successfully.

## 4. Expected Result

After completing this exercise, the project contains four CDS Projection Views:

1. `ZC_SO_CUSTOMER_3722`
2. `ZC_SO_PRODUCT_3722`
3. `ZC_SO_HEADER_3722`
4. `ZC_SO_ITEM_3722`

The projection views expose the required fields and relationships from their corresponding interface views.

The Sales Order Header projection exposes the Customer association and Item composition. The Sales Order Item projection exposes the parent Sales Order and Product associations.

These projection views prepare the application layer for the next stages of RAP development.

## 5. Summary

In this exercise, four CDS Projection Views were created using Eclipse ADT.

Each projection view was connected to its corresponding interface view. Required business fields, currency and quantity semantics, associations, and compositions were exposed.

The Customer, Product, and Sales Order Header were configured as root projection entities, while Sales Order Item was maintained as a child projection entity.

The completed projection layer provides the foundation for creating Behavior Projection Definitions and exposing the business objects through the RAP application.