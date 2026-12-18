# Exercise 9 – RAP Actions and Feature Control

## 1. Introduction

In this exercise, RAP Actions, Instance Feature Control, Customer Draft Management, and persistence mappings were implemented and updated in the SAP Sales Order Management RAP application.

Three custom actions — **Submit, Approve, and Reject** — were introduced to manage the Sales Order status workflow. Instance feature control was implemented to enable or disable these actions dynamically according to the current Sales Order status.

Customer draft functionality was configured to support creating, editing, and activating Customer records through SAP Fiori Elements.

Additional improvements included persistence mappings for Product, Header, and Item Behavior Definitions, managed numbering for ItemUUID, database table primary-key index annotations, and correction of the Service Definition label-length warning.

Customer Create, Read, Update, and Delete operations, along with Customer draft creation and activation, were successfully tested through the Fiori Elements application.

## 2. Objectives

- Implement custom RAP actions for Sales Order processing.
- Create Submit, Approve, and Reject actions.
- Implement action handler methods in the Header behavior pool.
- Configure instance feature control based on Sales Order status.
- Expose custom actions through the Header behavior projection.
- Display custom actions in the Fiori Elements interface.
- Configure draft functionality for the Customer entity.
- Implement Customer authorization methods.
- Add persistence mappings to Product, Header, and Item Behavior Definitions.
- Configure managed numbering for ItemUUID.
- Resolve database table primary-key index warnings.
- Resolve the Service Definition label-length warning.
- Activate and republish the OData V4 service binding.
- Test Customer CRUD operations and draft functionality.
- Maintain source-code backups of all 15 relevant SAP objects.

## 3. Development Steps

### Step 1: Define RAP Actions in the Header Behavior Definition

Open the Header Behavior Definition `ZI_SO_HEADER_3722` in Eclipse ADT.

Three custom RAP actions were added:

- Submit
- Approve
- Reject

The following action definitions were added:

```abap
action ( features : instance ) Submit result [1] $self;
action ( features : instance ) Approve result [1] $self;
action ( features : instance ) Reject result [1] $self;
```

The `features : instance` addition enables instance feature control for each action.

The `result [1] $self` addition returns the updated Sales Order instance after the action is executed.

### Step 2: Implement Instance Feature Control

The `get_instance_features` method was implemented in the local handler class `lhc_ZI_SO_HEADER_3722`.

The method reads the current Sales Order status and dynamically determines which actions should be enabled or disabled.

The configured business rules are:

| Sales Order Status | Submit | Approve | Reject |
|---|---|---|---|
| DRAFT | Enabled | Disabled | Disabled |
| SUBMITTED | Disabled | Enabled | Enabled |
| APPROVED | Disabled | Disabled | Disabled |
| REJECTED | Disabled | Disabled | Disabled |

This ensures that users can perform only the actions permitted by the current Sales Order status.

### Step 3: Implement Action Handler Methods

Three action handler methods were implemented in the Header behavior pool:

- `Submit`
- `Approve`
- `Reject`

Each method updates the Sales Order status and reads back the updated entity data to return the action result.

The status transitions are:

| Action | Status Transition |
|---|---|
| Submit | DRAFT → SUBMITTED |
| Approve | SUBMITTED → APPROVED |
| Reject | SUBMITTED → REJECTED |

The action implementations were activated successfully.

The complete execution of these actions with actual Sales Order records is reserved for Exercise 10.

### Step 4: Update the Header Behavior Projection Definition

Open the Header Behavior Projection Definition `ZC_SO_HEADER_3722`.

The following statements were added to expose the custom actions:

```abap
use action Submit;
use action Approve;
use action Reject;
```

The existing create, update, delete, and item association declarations were retained.

This makes the custom actions available through the projection layer.

### Step 5: Update the Header Metadata Extension

Open the Header Metadata Extension `ZC_SO_HEAD_MDE_3722`.

The three custom actions were added using `@UI.lineItem` with `#FOR_ACTION`.

| Action Label | Action | Position |
|---|---|---:|
| Submit Order | Submit | 80 |
| Approve Order | Approve | 90 |
| Reject Order | Reject | 100 |

The actions were associated with the `SalesOrderUUID` field.

This allows the actions to appear in the Sales Orders Fiori Elements interface.

### Step 6: Activate and Republish the Service Binding

After updating the behavior definitions and Metadata Extension, the relevant RAP objects were activated.

Open the existing service binding:

`ZSB_SO_SERVICE_3722`

Republish the service binding to apply the updated metadata.

Open the SalesOrders entity using the Fiori Elements Preview.

The following actions became visible in the application toolbar:

- Submit Order
- Approve Order
- Reject Order

This confirmed that the custom actions were successfully exposed through the OData V4 service and displayed in the Fiori Elements interface.

### Step 7: Configure Customer Draft Functionality

Draft functionality was configured for the Customer entity to support creating and editing Customer records before activation.

Open the Customer Behavior Definition `ZI_SO_CUSTOMER_3722`.

The following draft-related configuration was added:

```abap
with draft;
```

The behavior definition was configured with:

- Draft support using `with draft`.
- Draft table `ZSO_CUST_D_3722`.
- Draft actions: Edit, Activate, Discard, and Resume.
- Draft determination action: Prepare.
- Managed numbering for CustomerUUID.
- Total ETag using LastChangedAt.
- Persistence mapping between CDS fields and database table fields.

The Customer Behavior Projection Definition `ZC_SO_CUSTOMER_3722` was also updated to expose the draft functionality.

The draft table `ZSO_CUST_D_3722` was created and activated.

### Step 8: Implement Customer Authorization Methods

The Customer behavior pool `ZBP_I_SO_CUSTOMER_3722` was updated with two authorization methods in its local handler class:

- `get_instance_authorizations`
- `get_global_authorizations`

The instance authorization implementation allows update and delete operations.

The global authorization implementation allows the create operation.

These methods were implemented and activated successfully.

### Step 9: Add Persistence Mapping to Product Behavior Definition

Open the Product Behavior Definition `ZI_SO_PRODUCT_3722`.

Persistence mappings were added to connect the CDS fields with their corresponding database table columns in `ZSO_PROD_3722`.

This explicitly maps the Product CDS elements to the corresponding database table fields and addresses the missing persistence mapping warnings.

### Step 10: Add Persistence Mapping to Header Behavior Definition

Open the Header Behavior Definition `ZI_SO_HEADER_3722`.

An explicit persistence mapping was added for the Header database table `ZSO_HEAD_3722`.

This establishes the mapping between the Header CDS fields and their corresponding database table columns.

### Step 11: Update Item Behavior Definition and Managed Numbering

The Item behavior block was maintained inside the Header Behavior Definition `ZI_SO_HEADER_3722`.

Sales Order Items are child entities of the Sales Order Header composition. Therefore, their behavior definition is maintained as a separate `define behavior for ZI_SO_ITEM_3722` block within the same BDEF source object.

Managed numbering was configured for `ItemUUID`.

An explicit persistence mapping was also added for the Item database table `ZSO_ITEM_3722`.

The Quantity and Unit mappings were included, and managed numbering was configured for ItemUUID.

This addressed the Item persistence mapping and numbering warnings.

### Step 12: Resolve Database Table Primary-Key Index Warnings

During development, database table warnings indicated that the primary key should use an inverted individual index.

The annotation was added to the Customer and Product database tables.

**Customer Database Table:** `ZSO_CUST_3722`

**Product Database Table:** `ZSO_PROD_3722`

```abap
@AbapCatalog.primaryKey.invertedIndividualIndex : true
```

The Header database table `ZSO_HEAD_3722` already contained this annotation, so no additional change was required.

After saving and activating the Customer and Product tables, the corresponding primary-key index warnings were resolved.

### Step 13: Resolve Service Definition Label-Length Warning

The Service Definition `ZSD_SO_SERVICE_3722` initially contained a label exceeding the permitted 40-character limit.

The label was shortened from:

```abap
@EndUserText.label: 'Sales Order Management Service Definition'
```

to:

```abap
@EndUserText.label: 'Sales Order Management Service'
```

The updated Service Definition was saved and activated.

This resolved the label-length warning.

### Step 14: Save, Activate, and Check Development Warnings

After completing the changes:

1. Save the updated RAP objects using `Ctrl + S`.
2. Activate the relevant database tables, behavior definitions, behavior projections, Metadata Extensions, and Service Definition.
3. Open the Problems view in Eclipse ADT.
4. Refresh the package `ZRAP_SALES_ORD_3722`.
5. Review the remaining errors and warnings.
6. Republish the Service Binding if required.

The persistence mapping warnings, Item UUID numbering warning, primary-key index warnings, and Service Definition label-length warning addressed during this exercise were resolved.

## 4. Testing and Results

### 4.1 Customer Functionality Testing

The Customer entity was tested through the Fiori Elements Preview.

The following operations were successfully tested:

| Operation | Result |
|---|---|
| Display Customer Records | Successful |
| Create Customer | Successful |
| Read Customer Details | Successful |
| Update Customer | Successful |
| Delete Customer | Successful |
| Create Customer Draft | Successful |
| Activate Customer Draft | Successful |

A test Customer record was created and displayed in the Customers list.

The Customer details page was opened, and the Edit and Delete operations were tested.

Customer draft creation and activation were also verified successfully.

### 4.2 Customer Functionality Screenshots

The following screenshots demonstrate Customer list display, draft creation, record selection, viewing, editing, updating, and deletion through the Fiori Elements application.

**1. Customer List**

![Customer List](images/EX9-01-customer-list.png)

*Customer records displayed in the Fiori Elements application.*

**2. Customer Draft Creation**

![Customer Draft Creation](images/EX9-02-customer-draft-create.png)

*Customer draft form with Create and Discard Draft options.*

**3. Customer List Selection**

![Customer List Selection](images/EX9-03-customer-list-selection.png)

*Selecting a Customer record from the list.*

**4. Customer Draft Details**

![Customer Draft Details](images/EX9-04-customer-draft-details.png)

*Customer details entered during draft creation.*

**5. Customer Details Before Editing**

![Customer Details Before Editing](images/EX9-05-customer-details-before-edit.png)

*Existing Customer details displayed before making changes.*

**6. Customer Edit Form**

![Customer Edit Form](images/EX9-06-customer-edit-form.png)

*Editing the existing Customer information.*

**7. Customer Updated Details**

![Customer Updated Details](images/EX9-07-customer-updated-details.png)

*Customer details displayed after successfully saving the changes.*

**8. Customer Delete Confirmation**

![Customer Delete Confirmation](images/EX9-08-customer-delete-confirmation.png)

*Confirmation dialog displayed before deleting the selected Customer record.*

**9. Customer Deletion Result**

![Customer Deletion Result](images/EX9-09-customer-deletion-result.png)

*Customer list displayed after successful deletion.*

### 4.3 Sales Order Action Availability

The Sales Orders entity was opened in the Fiori Elements Preview after republishing the service binding.

The following custom actions were visible in the application toolbar:

- Submit Order
- Approve Order
- Reject Order

![Sales Order Actions](images/EX9-10-sales-order-actions-toolbar.png)

*Sales Orders Fiori Elements application displaying the Submit Order, Approve Order, and Reject Order toolbar actions.*

This confirms that the three custom actions are exposed through the service binding and Metadata Extension.

**Note:** This screenshot demonstrates action availability only. Complete action execution, status transitions, and enabled/disabled behavior will be tested using actual Sales Order records in Exercise 10.

## 5. Source Code Files

All relevant changed SAP source objects are maintained as reference copies in the following directory:

`documentation/Exercise-9/source/`

A total of **15 source files** are included. These files contain the complete source code of the corresponding SAP objects, rather than only the individual lines changed during this exercise.

### 5.1 Source File Reference

| No. | SAP Object | Object Type | Source File |
|---:|---|---|---|
| 1 | `ZI_SO_HEADER_3722` | BDEF | `EX9_1_BDEF_ZI_SO_HEADER_3722.txt` |
| 2 | `ZBP_I_SO_HEADER_3722` | CLAS | `EX9_2_CLAS_ZBP_I_SO_HEADER_3722.txt` |
| 3 | `ZC_SO_HEADER_3722` | BDEF | `EX9_3_BDEF_ZC_SO_HEADER_3722.txt` |
| 4 | `ZC_SO_HEAD_MDE_3722` | DDLX | `EX9_4_DDLX_ZC_SO_HEAD_MDE_3722.txt` |
| 5 | `ZI_SO_CUSTOMER_3722` | BDEF | `EX9_5_BDEF_ZI_SO_CUSTOMER_3722.txt` |
| 6 | `ZBP_I_SO_CUSTOMER_3722` | CLAS | `EX9_6_CLAS_ZBP_I_SO_CUSTOMER_3722.txt` |
| 7 | `ZC_SO_CUSTOMER_3722` | BDEF | `EX9_7_BDEF_ZC_SO_CUSTOMER_3722.txt` |
| 8 | `ZI_SO_PRODUCT_3722` | BDEF | `EX9_8_BDEF_ZI_SO_PRODUCT_3722.txt` |
| 9 | `ZSO_CUST_3722` | TABL | `EX9_9_TABL_ZSO_CUST_3722.txt` |
| 10 | `ZSO_PROD_3722` | TABL | `EX9_10_TABL_ZSO_PROD_3722.txt` |
| 11 | `ZSO_CUST_D_3722` | TABL | `EX9_11_TABL_ZSO_CUST_D_3722.txt` |
| 12 | `ZSD_SO_SERVICE_3722` | SRVD | `EX9_12_SRVD_ZSD_SO_SERVICE_3722.txt` |
| 13 | `ZC_SO_CUST_MDE_3722` | DDLX | `EX9_13_DDLX_ZC_SO_CUST_MDE_3722.txt` |
| 14 | `ZSO_HEAD_3722` | TABL | `EX9_14_TABL_ZSO_HEAD_3722.txt` |
| 15 | `ZBP_I_SO_PRODUCT_3722` | CLAS | `EX9_15_CLAS_ZBP_I_SO_PRODUCT_3722.txt` |

**Important:** The Product behavior pool `ZBP_I_SO_PRODUCT_3722` is included as the 15th source file for reference. Its source code is maintained separately from the Header and Customer behavior pools.

### 5.2 How to Restore or Replace SAP Object Source Code

The `.txt` files are complete source-code backups of the corresponding SAP objects. They can be used to restore or replace the source code directly in Eclipse ADT.

Follow these steps carefully:

1. Open Eclipse ADT.
2. Connect to the SAP system and open the package `ZRAP_SALES_ORD_3722`.
3. Locate the SAP object you want to restore or update.
4. Open the corresponding `.txt` file from `documentation/Exercise-9/source/` in VS Code.
5. Select and copy the complete source code from that file.
6. Return to Eclipse ADT and open the matching SAP object in its source editor.
7. Select the existing source code and replace it with the complete copied source code.
8. Save the object using `Ctrl + S`.
9. Activate the object using `Ctrl + F3` or the Activate option.
10. Check the Problems view and resolve any activation errors before proceeding.

**Important precautions:**

- Always match the source file to the exact SAP object name and object type.
- Replace the complete source only when restoring the corresponding object to the saved Exercise 9 version.
- Do not paste a source file into a different SAP object.
- The Item behavior block is included inside `ZI_SO_HEADER_3722`; there is no separate Item BDEF source file in this exercise.
- Replace and activate dependent objects in an appropriate order. For example, activate database tables and CDS objects before dependent behavior definitions where necessary.
- Take a backup of the current SAP source before replacing it.
- These `.txt` files are documentation backups, not directly executable SAP objects or an automatic import mechanism.

## 6. Expected Result

After completing this exercise:

- The Submit, Approve, and Reject RAP actions are defined.
- Action handler methods are implemented in the Header behavior pool.
- Instance feature control is configured according to Sales Order status.
- Custom actions are exposed through the Header behavior projection.
- The three actions are displayed in the Fiori Elements interface.
- Customer draft functionality is configured and activated.
- Customer Create, Read, Update, and Delete operations work successfully.
- Customer draft creation and activation work successfully.
- Customer authorization methods are implemented.
- Product persistence mappings are configured.
- Header persistence mappings are configured.
- Item persistence mappings are configured.
- Managed numbering is configured for ItemUUID.
- Customer and Product primary-key index warnings are addressed.
- The Service Definition label-length warning is resolved.
- The OData V4 service binding is updated and republished.
- Complete source-code backups of the 15 relevant changed SAP objects are maintained in the Exercise-9 source folder.

## 7. Summary

In this exercise, RAP Actions and Instance Feature Control were implemented in the SAP Sales Order Management application.

The Submit, Approve, and Reject actions were defined in the Header Behavior Definition and implemented through the behavior pool. Instance feature control was configured to determine action availability according to the current Sales Order status.

The custom actions were exposed through the Header Behavior Projection Definition and displayed in the Fiori Elements interface using the Header Metadata Extension.

Customer Draft Management was also configured, including the draft table, draft actions, managed numbering, ETag configuration, persistence mapping, and authorization methods. Customer creation, display, editing, deletion, draft creation, and draft activation were successfully tested.

Additional improvements were made to the Product, Header, and Item Behavior Definitions by adding explicit persistence mappings and configuring managed numbering for ItemUUID.

Database table primary-key index annotations were added to the Customer and Product tables, and the Service Definition label was shortened to resolve its length warning.

The Fiori Elements Preview confirmed that the custom Sales Order actions are available in the application interface.

Finally, complete source-code backups of the 15 relevant changed SAP objects were organized in the Exercise-9 source directory for future reference and restoration.

The complete execution and status-transition testing of the Sales Order actions will be carried out in Exercise 10.
