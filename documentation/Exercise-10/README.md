# Exercise 10 – Sales Order Draft Management

## 1. Overview

This exercise focuses on implementing **Draft Management** in the SAP Sales Order Management application using the ABAP RESTful Application Programming Model (RAP).

The objective is to enhance the existing Sales Order Management application by introducing draft capabilities for Sales Order Header, Sales Order Items, and Product master data.

Draft management allows users to create and modify records temporarily before activating the changes and saving them to the active database tables.

Along with draft functionality, this exercise includes automatic header initialization, product-based item calculations, Sales Order total calculation, RAP actions, side effects configuration, and Fiori Elements metadata enhancements.

## 2. Objectives

- Implement draft functionality for Sales Order Header.
- Implement draft functionality for Sales Order Items.
- Implement draft functionality for Product master data.
- Create separate draft database tables.
- Configure draft behavior in RAP behavior definitions.
- Enhance CDS interface and projection views.
- Implement automatic Sales Order Header initialization.
- Automatically populate item details based on the selected product.
- Calculate item amounts based on quantity and unit price.
- Calculate the total amount of a Sales Order.
- Configure RAP side effects for dependent field updates.
- Enhance the Fiori Elements interface using metadata extensions.
- Test the draft-enabled application through Fiori Elements Preview.

## 3. Draft Database Tables

Three separate draft tables were created to support draft management for Sales Order Header, Sales Order Items, and Product master data.

### 3.1 Sales Order Header Draft Table

**Object:** `ZSO_HEAD_D_3722`

**Source File:** [EX10-11-TABL-ZSO_HEAD_D_3722.txt](source/EX10-11-TABL-ZSO_HEAD_D_3722.txt)

```abap
@EndUserText.label : 'Sales Order Header Draft Table'
@AbapCatalog.enhancement.category : #EXTENSIBLE_ANY
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
@AbapCatalog.primaryKey.invertedIndividualIndex : true
define table zso_head_d_3722 {
  key mandt              : mandt not null;
  key salesorderuuid     : sysuuid_x16 not null;
  customeruuid           : sysuuid_x16;
  orderdate              : abap.dats;
  status                 : abap.char(10);
  @Semantics.amount.currencyCode : 'zso_head_d_3722.currencycode'
  totalamount            : abap.curr(15,2);
  currencycode           : abap.cuky;
  createdby              : abp_creation_user;
  createdat              : abp_creation_tstmpl;
  lastchangedby          : abp_lastchange_user;
  lastchangedat          : abp_lastchange_tstmpl;
  locallastchangedat     : abp_locinst_lastchange_tstmpl;
  "%admin"               : include sych_bdl_draft_admin_inc;
}
```

**Purpose:**

- Stores temporary Sales Order Header records.
- Maintains Customer, Order Date, Status, and Total Amount.
- Maintains creation and modification information.
- Includes RAP draft administration fields.

### 3.2 Sales Order Item Draft Table

**Object:** `ZSO_ITEM_D_3722`

**Source File:** [EX10-12-TABL-ZSO_ITEM_D_3722.txt](source/EX10-12-TABL-ZSO_ITEM_D_3722.txt)

```abap
@EndUserText.label : 'Sales Order Item Draft Table'
@AbapCatalog.enhancement.category : #EXTENSIBLE_ANY
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
@AbapCatalog.primaryKey.invertedIndividualIndex : true
define table zso_item_d_3722 {
  key mandt          : mandt not null;
  key salesorderuuid : sysuuid_x16 not null;
  key itemuuid       : sysuuid_x16 not null;
  productuuid        : sysuuid_x16;
  @Semantics.quantity.unitOfMeasure : 'zso_item_d_3722.unit'
  quantity           : abap.quan(13,3);
  unit               : abap.unit(3);
  @Semantics.amount.currencyCode : 'zso_item_d_3722.currencycode'
  unitprice          : abap.curr(15,2);
  currencycode       : abap.cuky;
  @Semantics.amount.currencyCode : 'zso_item_d_3722.currencycode'
  itemamount         : abap.curr(15,2);
  "%admin"           : include sych_bdl_draft_admin_inc;
}
```

**Purpose:**

- Stores temporary Sales Order Item records.
- Maintains the relationship with the Sales Order Header.
- Stores selected Product, Quantity, Unit Price, and Item Amount.
- Includes RAP draft administration fields.

### 3.3 Product Draft Table

**Object:** `ZSO_PROD_D_3722`

**Source File:** [EX10-13-TABL-ZSO_PROD_D_3722.txt](source/EX10-13-TABL-ZSO_PROD_D_3722.txt)

```abap
@EndUserText.label : 'Product Draft Table'
@AbapCatalog.enhancement.category : #EXTENSIBLE_ANY
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
@AbapCatalog.primaryKey.invertedIndividualIndex : true
define table zso_prod_d_3722 {
  key mandt              : mandt not null;
  key productuuid        : sysuuid_x16 not null;
  productname            : abap.char(100);
  description            : abap.char(255);
  @Semantics.amount.currencyCode : 'zso_prod_d_3722.currencycode'
  unitprice              : abap.curr(15,2);
  currencycode           : abap.cuky;
  unit                   : abap.unit(3);
  createdby              : abp_creation_user;
  createdat              : abp_creation_tstmpl;
  lastchangedby          : abp_lastchange_user;
  lastchangedat          : abp_lastchange_tstmpl;
  locallastchangedat     : abp_locinst_lastchange_tstmpl;
  "%admin"               : include sych_bdl_draft_admin_inc;
}
```

**Purpose:**

- Stores temporary Product master records.
- Maintains Product Name, Description, Unit Price, Currency, and Unit.
- Maintains creation and modification information.
- Includes RAP draft administration fields.

All three draft tables use the `sych_bdl_draft_admin_inc` structure for draft administration.

## 4. CDS View Enhancements

The existing CDS interface and projection views were enhanced to support the draft-enabled RAP business objects.

### 4.1 Sales Order Header Interface View

**Object:** `ZI_SO_HEADER_3722`

The Sales Order Header interface view provides access to the Sales Order Header data.

It contains:

- Sales Order UUID
- Customer UUID
- Order Date
- Status
- Total Amount
- Currency Code
- Created By and Created At
- Last Changed By and Last Changed At
- Customer association
- Sales Order Items composition

The following associations are maintained:

| Association | Description |
|---|---|
| `_Customer` | Association with the Customer interface view |
| `_Items` | Composition with the Sales Order Item interface view |

### 4.2 Sales Order Item Interface View

**Object:** `ZI_SO_ITEM_3722`

The Sales Order Item interface view provides access to individual Sales Order Items.

It contains:

- Sales Order UUID
- Item UUID
- Product UUID
- Quantity
- Unit
- Unit Price
- Item Amount
- Currency Code

The following associations are maintained:

| Association | Description |
|---|---|
| `_SalesOrder` | Parent association with Sales Order Header |
| `_Product` | Association with Product master data |

### 4.3 Projection Views

The existing projection views were enhanced to expose the required fields and associations to the Fiori Elements application.

The following projection views were maintained:

- `ZC_SO_HEADER_3722`
- `ZC_SO_ITEM_3722`
- `ZC_SO_PRODUCT_3722`

The associations were redirected to their corresponding projection views where required.

## 5. RAP Behavior Definition Configuration

Draft functionality was enabled through RAP behavior definitions.

### 5.1 Sales Order Header Behavior

**Object:** `ZI_SO_HEADER_3722` – Behavior Definition

The Header behavior definition was configured with:

- Managed implementation.
- Strict mode 2.
- Draft table `ZSO_HEAD_D_3722`.
- Lock master.
- Total ETag using `LastChangedAt`.
- Managed numbering for `SalesOrderUUID`.
- Create, update, and delete operations.
- Draft actions.

The following draft actions were configured:

| Draft Action | Purpose |
|---|---|
| Edit | Starts editing an existing Sales Order |
| Activate | Saves the draft as active data |
| Discard | Discards the draft |
| Resume | Resumes an existing draft |
| Prepare | Performs draft preparation |

The existing business actions were also retained:

- Submit
- Approve
- Reject

The `InitializeHeader` determination was configured to initialize new Sales Order Header records.

The `_Items` association was configured to support the creation of Sales Order Items within a Sales Order.

### 5.2 Sales Order Item Behavior

**Object:** `ZI_SO_ITEM_3722` – Behavior Definition

The Item behavior definition was configured with:

- Managed persistence.
- Draft table `ZSO_ITEM_D_3722`.
- Lock dependent by `_SalesOrder`.
- Authorization dependent by `_SalesOrder`.
- Managed numbering for `ItemUUID`.
- Update and delete operations.
- Parent association with draft support.

The `CalculateItemDetails` determination was configured to calculate item-related information when an item is created or relevant fields are modified.

### 5.3 Product Behavior

**Object:** `ZI_SO_PRODUCT_3722` – Behavior Definition

The Product behavior definition was configured with:

- Managed implementation.
- Draft table `ZSO_PROD_D_3722`.
- Lock master.
- Total ETag using `LastChangedAt`.
- Managed numbering for `ProductUUID`.
- Create, update, and delete operations.
- Draft actions.

This allows Product master records to be created and modified using draft functionality.

### 5.4 Projection Behavior Definitions

The corresponding projection behavior definitions were updated to expose the required operations and draft actions to the consumption layer.

## 6. Automatic Sales Order Header Initialization

A determination named `InitializeHeader` was implemented in the Sales Order Header behavior implementation class.

**Implementation Class:** `ZBP_I_SO_HEADER_3722`

The determination initializes the following values when a new Sales Order Header is created:

| Field | Initial Value |
|---|---|
| Order Date | Current Date |
| Status | DRAFT |
| Currency Code | INR |

This reduces manual data entry and ensures that newly created Sales Orders receive the required initial values.

## 7. Automatic Sales Order Item Calculation

A determination named `CalculateItemDetails` was implemented in the local Item handler class.

**Implementation Class:** `ZBP_I_SO_HEADER_3722`

The determination performs the following operations:

1. Reads the affected Sales Order Item records.
2. Collects the selected Product UUIDs.
3. Reads the corresponding Product master data.
4. Retrieves the Product Unit Price, Currency Code, and Unit.
5. Calculates the Item Amount.
6. Updates the Sales Order Item fields.
7. Reads the related Sales Order Header.
8. Retrieves the associated Sales Order Items.
9. Calculates the total amount of the Sales Order.
10. Updates the Sales Order Header Total Amount.

### 7.1 Item Amount Calculation

The Item Amount is calculated using:

`Item Amount = Quantity × Unit Price`

**Example:**

| Field | Value |
|---|---:|
| Quantity | 5 |
| Unit Price | ₹200 |
| Item Amount | ₹1,000 |

### 7.2 Sales Order Total Amount Calculation

The Sales Order Header Total Amount is calculated by adding the Item Amounts of its associated Sales Order Items.

`Total Amount = Sum of all Item Amounts`

**Example:**

| Item | Item Amount |
|---|---:|
| Item 1 | ₹1,000 |
| Item 2 | ₹2,000 |
| Item 3 | ₹500 |
| **Total Amount** | **₹3,500** |

This calculation updates the Sales Order Header Total Amount using the item amounts processed by the determination.

## 8. RAP Side Effects

Side effects were configured in the Sales Order Item behavior definition to describe which dependent fields are affected when specific fields change.

The following side effects were declared:

| Changed Field | Affected Fields |
|---|---|
| ProductUUID | Unit, UnitPrice, CurrencyCode, ItemAmount |
| Quantity | ItemAmount, Sales Order Header TotalAmount |

This configuration describes the dependencies between Product selection, Quantity, Item Amount, and Sales Order Total Amount.

**Implementation Note:**

The side effects declaration was activated in the base Item behavior definition. An attempt to add `use side effects;` in the projection behavior definition was not accepted by the SAP environment used for this project, so it was removed.

Immediate UI refresh and recalculation behavior still require further testing and refinement.

## 9. Fiori Elements Metadata Extensions

Metadata extensions were updated to improve the presentation of Sales Order Header, Sales Order Item, and Product information in the Fiori Elements application.

The following metadata extension objects were updated:

| Object | Description |
|---|---|
| `ZC_SO_HEAD_MDE_3722` | Sales Order Header UI annotations |
| `ZC_SO_ITEM_MDE_3722` | Sales Order Item UI annotations |
| `ZC_SO_PROD_MDE_3722` | Product UI annotations |

These metadata extensions help define the presentation of fields and information in the Fiori Elements interface.

## 10. Existing Sales Order Actions

The existing Sales Order business actions were retained as part of the draft-enabled implementation.

| Action | Purpose |
|---|---|
| Submit | Submits a Sales Order |
| Approve | Approves a submitted Sales Order |
| Reject | Rejects a submitted Sales Order |

These actions were implemented in the earlier development phase and were not newly introduced in this exercise.

Instance feature control determines their availability according to the Sales Order status.

## 11. Modified SAP Objects and Source Code References

A total of 13 SAP development objects were modified or created for this exercise.

The corresponding source files are maintained in the `source` folder.

Each source file can be opened directly using the links below.

| No. | SAP Object | Object Type | Source Code |
|---:|---|---|---|
| 1 | `ZBP_I_SO_HEADER_3722` | CLAS | [View Source](source/EX10-01-CLAS-ZBP_I_SO_HEADER_3722.txt) |
| 2 | `ZC_SO_HEAD_MDE_3722` | DDLX | [View Source](source/EX10-02-DDLX-ZC_SO_HEAD_MDE_3722.txt) |
| 3 | `ZC_SO_HEADER_3722` | BDEF | [View Source](source/EX10-03-BDEF-ZC_SO_HEADER_3722.txt) |
| 4 | `ZC_SO_ITEM_MDE_3722` | DDLX | [View Source](source/EX10-04-DDLX-ZC_SO_ITEM_MDE_3722.txt) |
| 5 | `ZC_SO_PROD_MDE_3722` | DDLX | [View Source](source/EX10-05-DDLX-ZC_SO_PROD_MDE_3722.txt) |
| 6 | `ZC_SO_PRODUCT_3722` | BDEF | [View Source](source/EX10-06-BDEF-ZC_SO_PRODUCT_3722.txt) |
| 7 | `ZI_SO_HEADER_3722` | BDEF | [View Source](source/EX10-07-BDEF-ZI_SO_HEADER_3722.txt) |
| 8 | `ZI_SO_HEADER_3722` | DDLS | [View Source](source/EX10-08-DDLS-ZI_SO_HEADER_3722.txt) |
| 9 | `ZI_SO_ITEM_3722` | DDLS | [View Source](source/EX10-09-DDLS-ZI_SO_ITEM_3722.txt) |
| 10 | `ZI_SO_PRODUCT_3722` | BDEF | [View Source](source/EX10-10-BDEF-ZI_SO_PRODUCT_3722.txt) |
| 11 | `ZSO_HEAD_D_3722` | TABL | [View Source](source/EX10-11-TABL-ZSO_HEAD_D_3722.txt) |
| 12 | `ZSO_ITEM_D_3722` | TABL | [View Source](source/EX10-12-TABL-ZSO_ITEM_D_3722.txt) |
| 13 | `ZSO_PROD_D_3722` | TABL | [View Source](source/EX10-13-TABL-ZSO_PROD_D_3722.txt) |

## 12. Application Screenshots

The following screenshots show the Sales Order Management application after implementing the draft management enhancements.

### 12.1 Sales Order List

![Sales Order List](images/EX10-01-sales-order-list.png)

### 12.2 Sales Order Details and Items

![Sales Order Details](images/EX10-02-sales-order-details.png)

### 12.3 Product List

![Product List](images/EX10-03-product-list.png)

### 12.4 Product Details

![Product Details](images/EX10-04-product-details.png)

## 13. Testing and Results

The application was tested using SAP Fiori Elements Preview through the published service binding.

| No. | Test Scenario | Result / Observation |
|---:|---|---|
| 1 | Open Sales Order List | Verified |
| 2 | Open Sales Order Details | Verified |
| 3 | Create a Sales Order | Tested |
| 4 | Initialize Sales Order Header fields | Tested |
| 5 | Create Sales Order Items | Tested |
| 6 | Select Product for an Item | Tested |
| 7 | Populate Product-related Item Details | Partially verified; behavior was inconsistent across subsequent items |
| 8 | Calculate Item Amount | Tested during initial item creation |
| 9 | Calculate Sales Order Total Amount | Verified during Sales Order creation |
| 10 | Open Product List | Verified |
| 11 | Open Product Details | Verified |
| 12 | Configure Draft Actions | Activated and exposed through behavior definitions |
| 13 | Change Quantity in an Existing Draft | Further refinement required |
| 14 | Recalculate Total Amount after Item Deletion | Not implemented |

## 14. Pending Improvements

The following improvements remain for future development:

1. **Quantity Change Recalculation:** Ensure that changing the Quantity of an existing draft item immediately recalculates the Item Amount.
2. **Header Total Amount Refresh:** Ensure that the Sales Order Header Total Amount refreshes immediately after item modifications.
3. **Item Deletion Recalculation:** Recalculate the Sales Order Total Amount when an existing item is deleted.
4. **Side Effects and UI Refresh:** Complete testing and refinement of the side effects behavior in the Fiori Elements interface.
5. **Multiple Item Consistency:** Improve and verify automatic Product detail population and calculations when multiple items are added to the same Sales Order.
6. **Draft Lifecycle Testing:** Perform additional end-to-end testing of Edit, Activate, Discard, Resume, and Prepare actions.

## 15. Conclusion

In this exercise, the existing SAP Sales Order Management application was enhanced with draft management capabilities using the ABAP RESTful Application Programming Model.

Separate draft tables were created for Sales Order Header, Sales Order Items, and Product master data. The corresponding CDS views and RAP behavior definitions were updated to support draft operations.

Automatic Sales Order Header initialization and Product-based Item calculations were also implemented. The application calculates Item Amounts and updates the Sales Order Header Total Amount through the Item determination.

The Fiori Elements interface was tested using the published service binding.

This exercise establishes the foundation for draft-based Sales Order processing and provides a base for further improvements to calculation consistency, side effects, and user interface refresh behavior.