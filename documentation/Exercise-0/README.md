# Exercise 0 – Project Setup and Package Creation

## 1. Introduction

The objective of this exercise is to prepare the SAP ABAP development environment and create the development package for the **SAP Sales Order Management** application using Eclipse with ABAP Development Tools (ADT).

The ABAP package will serve as the foundation for developing the application's database tables, Core Data Services (CDS) views, behavior definitions, business logic, and Fiori Elements interface.

## 2. Project Objectives

- Prepare the SAP ABAP development environment.
- Open the SAP ABAP project in Eclipse ADT.
- Create a dedicated ABAP development package.
- Configure the package with the required description and superpackage.
- Verify that the package is available in Eclipse ADT.

## 3. Development Environment

| Component | Details |
|---|---|
| IDE | Eclipse with ABAP Development Tools (ADT) |
| SAP System | SAP ABAP Cloud Trial |
| Development Approach | ABAP RESTful Application Programming Model (RAP) |
| Database | SAP HANA |
| Group ID | 3722 |
| ABAP Package | `ZRAP_SALES_ORD_3722` |
| Package Description | Sales Order Management RAP Application |
| Superpackage | `ZLOCAL` |
| Original Language | English (EN) |

## 4. Creating the ABAP Development Package

### Step 1: Open Eclipse ADT

Launch Eclipse and open the existing SAP ABAP project.

Ensure that the SAP system connection is active and that the Project Explorer is visible.

### Step 2: Open the New ABAP Package Wizard

1. Navigate to the **Project Explorer**.
2. Locate your connected SAP ABAP project.
3. Right-click the ABAP project.
4. Select **New → ABAP Package**.

![Opening the New ABAP Package Wizard](images/EX0-01-open-abap-package-wizard.png)

*Selecting ABAP Package from the New menu in Eclipse ADT.*

### Step 3: Enter Package Details

Enter the following details in the ABAP Package creation wizard:

| Field | Value |
|---|---|
| Project | `L02_EN_1` |
| Name | `ZRAP_SALES_ORD_3722` |
| Description | `Sales Order Management RAP Application` |
| Original Language | English (EN) |
| Superpackage | `ZLOCAL` |

Enable **Add to favorite packages** so that the package is easily accessible from Eclipse ADT.

![Entering ABAP Package Details](images/EX0-02-enter-package-details.png)

*Entering the package name, description, original language, and superpackage.*

### Step 4: Complete Package Creation

1. Review all the entered package details.
2. Proceed through any remaining wizard configuration, if displayed.
3. Click **Finish** to create the package.
4. Wait for Eclipse ADT to complete the operation.

The package will be created in the connected SAP system.

### Step 5: Verify Package Creation

1. Return to the Eclipse Project Explorer.
2. Expand **Favorite Packages**.
3. Locate `ZRAP_SALES_ORD_3722`.
4. Confirm that the package is visible.

![Successfully Created ABAP Package](images/EX0-03-package-created.png)

*The new Sales Order Management package is visible under Favorite Packages in Eclipse ADT.*

## 5. Expected Result

After completing this exercise:

- The SAP ABAP development environment is ready.
- The package `ZRAP_SALES_ORD_3722` has been successfully created.
- The package is available under Favorite Packages in Eclipse ADT.
- The development package is ready for the next implementation steps.

## 6. Summary

In this exercise, the SAP ABAP development environment was prepared, and a dedicated development package named `ZRAP_SALES_ORD_3722` was created successfully.

This package will contain the development objects required for the Sales Order Management application.

**Next Exercise:** Exercise 1 – Database Table Creation and Data Model Setup.