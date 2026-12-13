# Exercise 7 – Metadata Extensions

## 1. Introduction

In this exercise, Metadata Extensions are created for the Customer, Product, Sales Order Header, and Sales Order Item projection views.

Metadata Extensions are used to define the user interface presentation of RAP applications through annotations. They configure list report columns, selection fields, object page sections, field labels, and identification fields for SAP Fiori Elements.

## 2. Objectives

- Enable Metadata Extensions for the projection views.
- Create four Metadata Extension objects.
- Configure UI header information.
- Configure list report columns.
- Configure selection fields and identification fields.
- Define the Sales Order Header object page and its Order Items section.
- Activate and verify the Metadata Extensions.

## 3. Development Steps

### Step 1: Enable Metadata Extensions in Projection Views

Before creating Metadata Extensions, the annotation `@Metadata.allowExtensions: true` must be added to the corresponding projection views.

The annotation was added to these four projection views:

| Projection View | Description |
|---|---|
| `ZC_SO_CUSTOMER_3722` | Customer Projection View |
| `ZC_SO_PRODUCT_3722` | Product Projection View |
| `ZC_SO_HEADER_3722` | Sales Order Header Projection View |
| `ZC_SO_ITEM_3722` | Sales Order Item Projection View |

Add the following annotation below the existing `@EndUserText.label` annotation in each projection view:

```abap
@Metadata.allowExtensions: true
```

For example, the Customer Projection View begins as follows:

```abap
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Customer Projection View'
@Metadata.allowExtensions: true

define root view entity ZC_SO_CUSTOMER_3722
```

Save and activate each updated projection view.

![Metadata Extensions created in Eclipse ADT](images/EX7-01-metadata-extensions.png)

*All four Metadata Extension objects displayed in the Eclipse ADT package.*

![Customer Projection View with Metadata Extensions enabled](images/EX7-02-customer-projection-metadata-allow-extensions.png)

*Customer Projection View showing the Metadata Extensions enablement annotation.*

### Step 2: Create Customer Metadata Extension

Create a Metadata Extension by right-clicking `ZC_SO_CUSTOMER_3722` and selecting:

**New → Metadata Extension**

Enter the following details:

| Field | Value |
|---|---|
| Name | `ZC_SO_CUST_MDE_3722` |
| Description | Customer Metadata Extension |
| Package | `ZRAP_SALES_ORD_3722` |
| Extended Entity | `ZC_SO_CUSTOMER_3722` |
| Original Language | EN |

Replace the generated template with the following code:

```abap
@Metadata.layer: #CORE

@UI.headerInfo: {
    typeName: 'Customer',
    typeNamePlural: 'Customers',
    title: {
        type: #STANDARD,
        value: 'CustomerName'
    }
}

annotate entity ZC_SO_CUSTOMER_3722
    with
{
    @UI.facet: [
        {
            id: 'CustomerDetails',
            purpose: #STANDARD,
            type: #IDENTIFICATION_REFERENCE,
            label: 'Customer Details',
            position: 10
        }
    ]

    @UI.lineItem: [{ position: 10, label: 'Customer Name' }]
    @UI.selectionField: [{ position: 10 }]
    @UI.identification: [{ position: 10 }]
    CustomerName;

    @UI.lineItem: [{ position: 20, label: 'Email' }]
    @UI.identification: [{ position: 20 }]
    Email;

    @UI.lineItem: [{ position: 30, label: 'Phone' }]
    @UI.identification: [{ position: 30 }]
    Phone;

    @UI.lineItem: [{ position: 40, label: 'City' }]
    @UI.identification: [{ position: 40 }]
    City;

    @UI.lineItem: [{ position: 50, label: 'Country' }]
    @UI.identification: [{ position: 50 }]
    Country;
}
```

Save and activate the Metadata Extension.

### Step 3: Create Product Metadata Extension

Create a Metadata Extension for `ZC_SO_PRODUCT_3722`.

Navigation:

**Right-click ZC_SO_PRODUCT_3722 → New → Metadata Extension**

Enter:

| Field | Value |
|---|---|
| Name | `ZC_SO_PROD_MDE_3722` |
| Description | Product Metadata Extension |
| Package | `ZRAP_SALES_ORD_3722` |
| Extended Entity | `ZC_SO_PRODUCT_3722` |
| Original Language | EN |

Replace the generated template with:

```abap
@Metadata.layer: #CORE

@UI.headerInfo: {
    typeName: 'Product',
    typeNamePlural: 'Products',
    title: {
        type: #STANDARD,
        value: 'ProductName'
    }
}

annotate entity ZC_SO_PRODUCT_3722
    with
{
    @UI.facet: [
        {
            id: 'ProductDetails',
            purpose: #STANDARD,
            type: #IDENTIFICATION_REFERENCE,
            label: 'Product Details',
            position: 10
        }
    ]

    @UI.lineItem: [{ position: 10, label: 'Product Name' }]
    @UI.selectionField: [{ position: 10 }]
    @UI.identification: [{ position: 10 }]
    ProductName;

    @UI.lineItem: [{ position: 20, label: 'Description' }]
    @UI.identification: [{ position: 20 }]
    Description;

    @UI.lineItem: [{ position: 30, label: 'Unit Price' }]
    @UI.identification: [{ position: 30 }]
    UnitPrice;

    @UI.lineItem: [{ position: 40, label: 'Currency' }]
    @UI.identification: [{ position: 40 }]
    CurrencyCode;

    @UI.lineItem: [{ position: 50, label: 'Unit' }]
    @UI.identification: [{ position: 50 }]
    Unit;
}
```

Save and activate the Metadata Extension.

### Step 4: Create Sales Order Header Metadata Extension

Create a Metadata Extension for `ZC_SO_HEADER_3722`.

Navigation:

**Right-click ZC_SO_HEADER_3722 → New → Metadata Extension**

Enter:

| Field | Value |
|---|---|
| Name | `ZC_SO_HEAD_MDE_3722` |
| Description | Sales Order Header Metadata Extension |
| Package | `ZRAP_SALES_ORD_3722` |
| Extended Entity | `ZC_SO_HEADER_3722` |
| Original Language | EN |

Replace the generated template with:

```abap
@Metadata.layer: #CORE

@UI.headerInfo: {
    typeName: 'Sales Order',
    typeNamePlural: 'Sales Orders',
    title: {
        type: #STANDARD,
        value: 'SalesOrderUUID'
    }
}

annotate entity ZC_SO_HEADER_3722
    with
{
    @UI.facet: [
        {
            id: 'OrderDetails',
            purpose: #STANDARD,
            type: #IDENTIFICATION_REFERENCE,
            label: 'Order Details',
            position: 10
        },
        {
            id: 'OrderItems',
            purpose: #STANDARD,
            type: #LINEITEM_REFERENCE,
            label: 'Order Items',
            position: 20,
            targetElement: '_Items'
        }
    ]

    @UI.lineItem: [{ position: 10, label: 'Sales Order ID' }]
    @UI.identification: [{ position: 10 }]
    SalesOrderUUID;

    @UI.lineItem: [{ position: 20, label: 'Customer' }]
    @UI.selectionField: [{ position: 10 }]
    @UI.identification: [{ position: 20 }]
    CustomerUUID;

    @UI.lineItem: [{ position: 30, label: 'Order Date' }]
    @UI.selectionField: [{ position: 20 }]
    @UI.identification: [{ position: 30 }]
    OrderDate;

    @UI.lineItem: [{ position: 40, label: 'Status' }]
    @UI.selectionField: [{ position: 30 }]
    @UI.identification: [{ position: 40 }]
    Status;

    @UI.lineItem: [{ position: 50, label: 'Total Amount' }]
    @UI.identification: [{ position: 50 }]
    TotalAmount;

    @UI.lineItem: [{ position: 60, label: 'Currency' }]
    @UI.identification: [{ position: 60 }]
    CurrencyCode;

    @UI.identification: [{ position: 70 }]
    _Customer;

    @UI.lineItem: [{ position: 70, label: 'Order Items' }]
    _Items;
}
```

Save and activate the Metadata Extension.

The Header Metadata Extension configures the Order Details and Order Items sections.

### Step 5: Create Sales Order Item Metadata Extension

Create a Metadata Extension for `ZC_SO_ITEM_3722`.

Navigation:

**Right-click ZC_SO_ITEM_3722 → New → Metadata Extension**

Enter:

| Field | Value |
|---|---|
| Name | `ZC_SO_ITEM_MDE_3722` |
| Description | Sales Order Item Metadata Extension |
| Package | `ZRAP_SALES_ORD_3722` |
| Extended Entity | `ZC_SO_ITEM_3722` |
| Original Language | EN |

Replace the generated template with:

```abap
@Metadata.layer: #CORE

annotate entity ZC_SO_ITEM_3722
    with
{
    @UI.lineItem: [{ position: 10, label: 'Item ID' }]
    @UI.identification: [{ position: 10 }]
    ItemUUID;

    @UI.lineItem: [{ position: 20, label: 'Product' }]
    @UI.identification: [{ position: 20 }]
    ProductUUID;

    @UI.lineItem: [{ position: 30, label: 'Quantity' }]
    @UI.identification: [{ position: 30 }]
    Quantity;

    @UI.lineItem: [{ position: 40, label: 'Unit' }]
    @UI.identification: [{ position: 40 }]
    Unit;

    @UI.lineItem: [{ position: 50, label: 'Unit Price' }]
    @UI.identification: [{ position: 50 }]
    UnitPrice;

    @UI.lineItem: [{ position: 60, label: 'Item Amount' }]
    @UI.identification: [{ position: 60 }]
    ItemAmount;

    @UI.lineItem: [{ position: 70, label: 'Currency' }]
    CurrencyCode;
}
```

Save and activate the Metadata Extension.

### Step 6: Verify Metadata Extension Objects

Verify that all four Metadata Extension objects are available inside the Metadata Extensions folder of the development package.

| Metadata Extension | Extended Entity |
|---|---|
| `ZC_SO_CUST_MDE_3722` | `ZC_SO_CUSTOMER_3722` |
| `ZC_SO_PROD_MDE_3722` | `ZC_SO_PRODUCT_3722` |
| `ZC_SO_HEAD_MDE_3722` | `ZC_SO_HEADER_3722` |
| `ZC_SO_ITEM_MDE_3722` | `ZC_SO_ITEM_3722` |

Verify that each Metadata Extension and its corresponding projection view is activated successfully.

## 4. Expected Result

After completing this exercise:

- Four Metadata Extension objects are created.
- Metadata Extensions are enabled in the four projection views.
- Customer UI annotations are configured.
- Product UI annotations are configured.
- Sales Order Header UI annotations are configured.
- Sales Order Item UI annotations are configured.
- Header and Item presentation is prepared for the Fiori Elements object page.

## 5. Summary

In this exercise, Metadata Extensions were created for Customer, Product, Sales Order Header, and Sales Order Item.

UI annotations were added to configure list report columns, selection fields, identification fields, header information, and object page sections.

These configurations prepare the projection layer for the next stage of the RAP application: Service Definition and Service Binding.