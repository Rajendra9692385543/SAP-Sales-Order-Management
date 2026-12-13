# Exercise 4 – RAP Behavior Definitions

## 1. Introduction

In this exercise, RAP Behavior Definitions are created for the Sales Order Management application using Eclipse ADT.

Behavior Definitions specify the operations that users can perform on business entities, such as creating, updating, and deleting records. They also define transactional relationships between parent and child entities.

The application uses managed RAP implementation. The Behavior Definition source code and implementation classes are generated automatically by the Eclipse ADT wizard.

## 2. Objectives

- Convert the required CDS interface views into root view entities.
- Create managed Behavior Definitions using the Eclipse ADT wizard.
- Configure Customer, Product, and Sales Order Header behavior.
- Establish the parent-child behavior between Sales Order Header and Sales Order Item.
- Generate the corresponding RAP implementation classes.
- Prepare the business objects for further RAP development.

## 3. Development Steps

### Step 1: Change the Required CDS Interface Views into Root View Entities

Before creating Behavior Definitions, update the following CDS Data Definitions:

1. `ZI_SO_CUSTOMER_3722`
2. `ZI_SO_PRODUCT_3722`
3. `ZI_SO_HEADER_3722`

Open each Data Definition in Eclipse ADT and change its declaration from:

```abap
define view entity
```

to:

```abap
define root view entity
```

For example, the Header Data Definition should begin with:

```abap
define root view entity ZI_SO_HEADER_3722
```

Save and activate each updated Data Definition.

![Sales Order Header root view declaration](images/EX4-04-header-root-view.png)

*Changing the Sales Order Header CDS Data Definition to a root view entity.*

**Repeat the same change for the Customer and Product Data Definitions.**

Do not change `ZI_SO_ITEM_3722` to a root view entity because it is maintained as a child entity of the Sales Order Header.

### Step 2: Create the Customer Behavior Definition

1. In Eclipse ADT, expand the package `ZRAP_SALES_ORD_3722`.
2. Expand **Core Data Services → Data Definitions**.
3. Locate `ZI_SO_CUSTOMER_3722`.
4. Right-click the Data Definition.
5. Select **New Behavior Definition**.

![Opening the New Behavior Definition option](images/EX4-01-new-behavior-definition-menu.png)

*Creating a Behavior Definition directly from the Customer Data Definition.*

Enter the following details in the wizard:

| Field | Value |
|---|---|
| Project | L02_EN_1 |
| Package | ZRAP_SALES_ORD_3722 |
| Name | ZI_SO_CUSTOMER_3722 |
| Description | Sales Order Customer Behavior Definition |
| Original Language | EN |
| Root Entity | ZI_SO_CUSTOMER_3722 |
| Implementation Type | Managed |

![Customer Behavior Definition wizard](images/EX4-02-customer-behavior-definition.png)

*Entering the Customer Behavior Definition details.*

Click **Next** and complete the wizard.

Eclipse ADT automatically generates the Customer Behavior Definition source code and its managed implementation class.

### Step 3: Create the Product Behavior Definition

Repeat the same process for the Product Data Definition:

1. Locate `ZI_SO_PRODUCT_3722` under **Data Definitions**.
2. Right-click it.
3. Select **New Behavior Definition**.
4. Enter the following details:

| Field | Value |
|---|---|
| Project | L02_EN_1 |
| Package | ZRAP_SALES_ORD_3722 |
| Name | ZI_SO_PRODUCT_3722 |
| Description | Sales Order Product Behavior Definition |
| Original Language | EN |
| Root Entity | ZI_SO_PRODUCT_3722 |
| Implementation Type | Managed |

Click **Next** and complete the wizard.

Eclipse ADT automatically generates the Product Behavior Definition and its managed implementation class.

### Step 4: Create the Sales Order Header Behavior Definition

Repeat the process for the Header Data Definition:

1. Locate `ZI_SO_HEADER_3722` under **Data Definitions**.
2. Right-click it.
3. Select **New Behavior Definition**.
4. Enter the following details:

| Field | Value |
|---|---|
| Project | L02_EN_1 |
| Package | ZRAP_SALES_ORD_3722 |
| Name | ZI_SO_HEADER_3722 |
| Description | Sales Order Header Behavior Definition |
| Original Language | EN |
| Root Entity | ZI_SO_HEADER_3722 |
| Implementation Type | Managed |

![Header Behavior Definition wizard](images/EX4-03-header-behavior-definition.png)

*Entering the Sales Order Header Behavior Definition details.*

Click **Next** and complete the wizard.

Eclipse ADT automatically generates the Header Behavior Definition and its managed implementation class. The generated definition also includes the behavior block for the Sales Order Item child entity.

**Important:** Do not create a separate Behavior Definition for `ZI_SO_ITEM_3722`. Its behavior is maintained within the Header Behavior Definition.

### Step 5: Save and Activate the Behavior Definitions

After creating all three Behavior Definition objects:

1. Open the Customer Behavior Definition and activate it.
2. Repeat the same process for the Product Behavior Definition.
3. Open the Header Behavior Definition.
4. Confirm that both Header and Item behavior blocks are present.
5. Save and activate the Header Behavior Definition.

Use these Eclipse ADT shortcuts:

- `Ctrl + S` – Save.
- `Ctrl + F3` – Activate.

Check the activation result in Eclipse ADT.

## 4. Expected Result

After completing this exercise, the project contains:

- Customer CDS root view entity.
- Product CDS root view entity.
- Sales Order Header CDS root view entity.
- Customer Behavior Definition.
- Product Behavior Definition.
- Sales Order Header Behavior Definition.
- Sales Order Item behavior maintained within the Header Behavior Definition.
- Automatically generated managed RAP implementation classes.

## 5. Summary

In this exercise, the required CDS interface views were updated to root view entities, and managed RAP Behavior Definitions were created using the Eclipse ADT wizard.

Customer and Product were configured as independent root entities. Sales Order Header was configured as the root entity of the sales order business object, with Sales Order Item maintained as its child entity.

The generated Behavior Definitions establish the transactional foundation required for the next stages of RAP application development.