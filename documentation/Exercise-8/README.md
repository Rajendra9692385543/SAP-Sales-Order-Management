# Exercise 8 – Service Definition and Service Binding

## 1. Introduction

In this exercise, the service definition and service binding were created for the Sales Order Management RAP application.

The service definition exposes the CDS projection views through a single service. The service binding publishes this service using the OData V4 protocol with the UI binding type. This makes the application available for preview through SAP Fiori Elements.

## 2. Objectives

- Create a service definition for the Sales Order Management application.
- Expose Customer, Product, Sales Order Header, and Sales Order Item projection views.
- Create an OData V4 UI service binding.
- Activate and publish the service binding.
- Preview the application using SAP Fiori Elements.

## 3. Development Steps

### Step 1: Create the Service Definition

In Eclipse ADT, open the package `ZRAP_SALES_ORD_3722`.

Navigate to:

`ZRAP_SALES_ORD_3722 → Business Services → Service Definitions`

Right-click **Service Definitions** and select **New Service Definition**.

Enter the following details:

| Field | Value |
|---|---|
| Project | `L02_EN_1` |
| Package | `ZRAP_SALES_ORD_3722` |
| Name | `ZSD_SO_SERVICE_3722` |
| Description | `Sales Order Management Service Definition` |
| Original Language | `EN` |
| Source Type | `Definition` |
| Referenced Object | `ZC_SO_CUSTOMER_3722` |

The Customer Projection View was selected as the referenced object when creating the service definition.

![New Service Definition wizard](images/EX8-01-service-definition-wizard.png)

*Creating the Sales Order Management Service Definition in Eclipse ADT.*

### Step 2: Define the Service

Open the newly created service definition `ZSD_SO_SERVICE_3722`.

Replace the existing source code with the following complete code:

```abap
@EndUserText.label: 'Sales Order Management Service Definition'

define service ZSD_SO_SERVICE_3722 {
  expose ZC_SO_CUSTOMER_3722 as Customers;
  expose ZC_SO_PRODUCT_3722  as Products;
  expose ZC_SO_HEADER_3722   as SalesOrders;
  expose ZC_SO_ITEM_3722     as SalesOrderItems;
}
```

The service exposes four projection entities:

| Projection View | Service Entity |
|---|---|
| `ZC_SO_CUSTOMER_3722` | `Customers` |
| `ZC_SO_PRODUCT_3722` | `Products` |
| `ZC_SO_HEADER_3722` | `SalesOrders` |
| `ZC_SO_ITEM_3722` | `SalesOrderItems` |

Activate the service definition.

### Step 3: Create the Service Binding

In the package explorer, navigate to:

`ZRAP_SALES_ORD_3722 → Business Services → Service Bindings`

Right-click **Service Bindings** and select **New Service Binding**.

Enter the following details:

| Field | Value |
|---|---|
| Project | `L02_EN_1` |
| Package | `ZRAP_SALES_ORD_3722` |
| Name | `ZSB_SO_SERVICE_3722` |
| Description | `Sales Order Management OData V4 Binding` |
| Original Language | `EN` |
| Binding Type | `OData V4 - UI` |
| Service Definition | `ZSD_SO_SERVICE_3722` |

![New Service Binding wizard](images/EX8-02-service-binding-wizard.png)

*Creating the OData V4 UI service binding.*

### Step 4: Activate and Publish the Service Binding

Open the newly created service binding `ZSB_SO_SERVICE_3722`.

Activate the service binding. After successful activation, the service version and exposed entity sets become available.

The service includes the following entities:

- Customers
- Products
- SalesOrders
- SalesOrderItems

The SalesOrders entity also displays its `_Items` composition association.

After activation, click **Publish** in the Local Service Endpoint section.

Once published, the endpoint status changes to **Published**.

![Published Service Binding](images/EX8-03-service-binding-published.png)

*Activated and published OData V4 service binding in Eclipse ADT.*

**Note:** If a 403 Forbidden error appears while opening the application or service page, refresh the browser and try again.

### Step 5: Preview the Fiori Elements Application

In the service binding editor, locate the **Entity Set and Association** section.

Select the **Customers** entity and click **Preview**.

The Fiori Elements application opens in the browser where the SAP account is already logged in.

The Customers application displays a table with the following configured columns:

- Customer Name
- Email
- Phone
- City
- Country

The table currently displays **No results found** because no customer records have been inserted into the database yet. This is expected at this stage.

![Fiori Elements application preview](images/EX8-04-fiori-elements-preview.png)

*Customers application opened through the Fiori Elements preview in the SAP-logged-in browser.*

## 4. Expected Result

After completing this exercise:

- The service definition `ZSD_SO_SERVICE_3722` is created and activated.
- Four projection views are exposed through the service definition.
- The service binding `ZSB_SO_SERVICE_3722` is created using the `OData V4 - UI` binding type.
- The service binding is activated and published.
- The Customers entity can be selected for preview.
- The Fiori Elements application opens successfully in the SAP-logged-in browser.
- The Customers application displays its configured table structure.

The table remains empty until customer data is created in the application.

## 5. Summary

In this exercise, the Sales Order Management RAP application was exposed through an OData V4 service definition and service binding. The service was activated and published, and the Customers entity was successfully opened through the Fiori Elements preview.

The application is now ready for the next development activities, including adding test records and implementing business logic.