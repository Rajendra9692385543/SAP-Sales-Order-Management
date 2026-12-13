# Exercise 1 – Database Table Creation

## 1. Introduction

In this exercise, we create four custom database tables for the SAP Sales Order Management application using Eclipse with ABAP Development Tools (ADT).

All four tables are created inside the package `ZRAP_SALES_ORD_3722`.

The tables are:

1. Customer Database Table
2. Product Database Table
3. Sales Order Header Database Table
4. Sales Order Item Database Table

## 2. Creating Database Tables

### Step 1: Open the ABAP Package

1. Open Eclipse ADT.
2. Navigate to Project Explorer.
3. Expand the SAP ABAP project `L02_EN_1`.
4. Locate the package `ZRAP_SALES_ORD_3722`.
5. Right-click the package.
6. Select **New → Other ABAP Repository Object**.

![Opening the New ABAP Repository Object menu](images/EX1-01-open-repository-object-menu.png)

*Opening the New ABAP Repository Object menu from the development package.*

### Step 2: Select Database Table

1. In the ABAP Repository Object window, search for `Database Table`.
2. Expand the Dictionary category.
3. Select **Database Table**.
4. Click Next.

![Selecting Database Table](images/EX1-02-select-database-table.png)

*Selecting Database Table from the ABAP Repository Object wizard.*

### Step 3: Enter Database Table Details

Enter the following information:

- Project: `L02_EN_1`
- Package: `ZRAP_SALES_ORD_3722`
- Name: Enter the required table name.
- Description: Enter the corresponding table description.
- Original Language: `EN`

Click Finish to create the database table.

![Entering Database Table Details](images/EX1-03-database-table-details.png)

*Entering the database table name, description, and package information.*

## 3. Customer Database Table

**Table Name:** `ZSO_CUST_3722`

**Description:** `Sales Order Customer Table`

**Instructions:**

1. Create a new Database Table using the steps above.
2. Enter the table name `ZSO_CUST_3722`.
3. Enter the description `Sales Order Customer Table`.
4. Click Finish.
5. Replace the generated source code with the following code.
6. Save the table.

**Code:**

```abap
@EndUserText.label : 'Sales Order Customer Table'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #ALLOWED

define table zso_cust_3722 {

  key client                : abap.clnt not null;
  key customer_uuid         : sysuuid_x16 not null;

  customer_name             : abap.char(100);
  email                     : abap.char(100);
  phone                     : abap.char(20);
  city                      : abap.char(60);
  country                   : abap.char(3);

  created_by                : abp_creation_user;
  created_at                : abp_creation_tstmpl;
  last_changed_by           : abp_lastchange_user;
  last_changed_at           : abp_lastchange_tstmpl;
  local_last_changed_at     : abp_locinst_lastchange_tstmpl;

}
```

### Step 4: Create Additional Database Tables Using the Shortcut

After creating the first database table, you can create the remaining tables directly from the Database Tables folder.

1. In Project Explorer, expand the package `ZRAP_SALES_ORD_3722`.
2. Expand **Dictionary**.
3. Expand **Database Tables**.
4. Right-click the **Database Tables** folder.
5. Select **New → Database Table**.
6. Enter the next table name and description.
7. Click Finish.
8. Repeat these steps for the remaining tables.

This shortcut avoids searching for Database Table again through the ABAP Repository Object wizard.

## 4. Product Database Table

**Table Name:** `ZSO_PROD_3722`

**Description:** `Sales Order Product Table`

**Instructions:**

1. Right-click the **Database Tables** folder.
2. Select **New → Database Table**.
3. Enter the table name `ZSO_PROD_3722`.
4. Enter the description `Sales Order Product Table`.
5. Click Finish.
6. Replace the generated source code with the following code.
7. Save the table.

**Code:**

```abap
@EndUserText.label : 'Sales Order Product Table'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #ALLOWED

define table zso_prod_3722 {

  key client                : abap.clnt not null;
  key product_uuid          : sysuuid_x16 not null;

  product_name              : abap.char(100);
  description               : abap.char(255);
  unit_price                : abap.curr(15,2);
  currency_code             : abap.cuky;
  unit                      : abap.unit(3);

  created_by                : abp_creation_user;
  created_at                : abp_creation_tstmpl;
  last_changed_by           : abp_lastchange_user;
  last_changed_at           : abp_lastchange_tstmpl;
  local_last_changed_at     : abp_locinst_lastchange_tstmpl;

}
```

## 5. Sales Order Header Database Table

**Table Name:** `ZSO_HEAD_3722`

**Description:** `Sales Order Header Table`

**Instructions:**

1. Right-click the **Database Tables** folder.
2. Select **New → Database Table**.
3. Enter the table name `ZSO_HEAD_3722`.
4. Enter the description `Sales Order Header Table`.
5. Click Finish.
6. Replace the generated source code with the following code.
7. Save the table.

**Code:**

```abap
@EndUserText.label : 'Sales Order Header Table'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #ALLOWED

define table zso_head_3722 {

  key client                : abap.clnt not null;
  key sales_order_uuid      : sysuuid_x16 not null;

  customer_uuid             : sysuuid_x16;
  order_date                : abap.dats;
  status                    : abap.char(10);
  total_amount              : abap.curr(15,2);
  currency_code             : abap.cuky;

  created_by                : abp_creation_user;
  created_at                : abp_creation_tstmpl;
  last_changed_by           : abp_lastchange_user;
  last_changed_at           : abp_lastchange_tstmpl;
  local_last_changed_at     : abp_locinst_lastchange_tstmpl;

}
```

## 6. Sales Order Item Database Table

**Table Name:** `ZSO_ITEM_3722`

**Description:** `Sales Order Item Table`

**Instructions:**

1. Right-click the **Database Tables** folder.
2. Select **New → Database Table**.
3. Enter the table name `ZSO_ITEM_3722`.
4. Enter the description `Sales Order Item Table`.
5. Click Finish.
6. Replace the generated source code with the following code.
7. Save the table.

**Code:**

```abap
@EndUserText.label : 'Sales Order Item Table'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #ALLOWED

define table zso_item_3722 {

  key client                : abap.clnt not null;
  key sales_order_uuid      : sysuuid_x16 not null;
  key item_uuid             : sysuuid_x16 not null;

  product_uuid              : sysuuid_x16;
  quantity                  : abap.quan(13,3);
  unit                      : abap.unit(3);
  unit_price                : abap.curr(15,2);
  currency_code             : abap.cuky;
  item_amount               : abap.curr(15,2);

}
```

## 7. Activating All Database Tables

After creating all four database tables, activate each table individually.

Follow these steps:

1. Open the first table `ZSO_CUST_3722`.
2. Save the source code.
3. Press `Ctrl + F3` to activate the table.
4. Check the Problems view for errors.
5. Repeat the same process for:
   - `ZSO_PROD_3722`
   - `ZSO_HEAD_3722`
   - `ZSO_ITEM_3722`
6. Make sure all four tables are activated successfully.

**Important:** Do not leave any database table inactive. Resolve all activation errors before proceeding.

## 8. Final Verification

After activating all tables:

1. Return to Project Explorer.
2. Expand the package `ZRAP_SALES_ORD_3722`.
3. Expand **Dictionary → Database Tables**.
4. Verify that all four database tables are visible.

![All Four Database Tables in Eclipse ADT](images/EX1-04-all-database-tables.png)

*All four custom database tables displayed inside the Sales Order Management package.*

Verify the following table names:

- `ZSO_CUST_3722`
- `ZSO_PROD_3722`
- `ZSO_HEAD_3722`
- `ZSO_ITEM_3722`

## 9. Expected Result

After completing this exercise:

- Four custom database tables are created.
- All four tables are activated successfully.
- Customer and product information structures are defined.
- Sales order header and item structures are defined.
- The database foundation is ready for CDS view development.

## 10. Summary

In this exercise, four custom database tables were created and activated in Eclipse ADT under the package `ZRAP_SALES_ORD_3722`.

These tables will be used to develop the CDS data model and implement the business logic of the Sales Order Management application.

**Next Exercise:** Exercise 2 – CDS Interface Views and Data Modeling.