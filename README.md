# CatalogCraft

CatalogCraft is a scalable e-commerce backend platform designed to manage complex product catalogs with variant combinations such as size, material, and finish.

The system models products, configurable attributes, and sellable SKUs while ensuring only valid variant combinations can be ordered.

---

## Catalog Service (T1)

The **catalog-service** is responsible for managing:

* Product catalog
* Product variants
* SKU combinations
* Category hierarchy

This module uses **Flyway migrations** to manage database schema.

---

## Database Tables

The following tables were created as part of **T1 Database Setup**.

| Table                | Purpose                                             |
| -------------------- | --------------------------------------------------- |
| category             | Stores product categories with hierarchy            |
| product              | Represents a marketing product                      |
| product_option       | Defines variant attributes (Size, Material, Finish) |
| product_option_value | Stores allowed values for each option               |
| sku                  | Represents sellable product variants                |
| sku_option_value     | Maps SKUs to option values                          |

---

## Entity Relationship Diagram

https://lucid.app/lucidchart/0c3905f6-7302-48f0-b2e5-12dc533fdf5f/edit?viewport_loc=-972%2C783%2C3106%2C1622%2C0_0&invitationId=inv_e3e88269-fc9c-45c2-8c32-7ffeae319d83

---

## Variant Modeling Example

Example product:

```
Dining Table
```

Options:

```
Size → 60", 72"
Top → Wood, Glass
Base → Wood, Metal
```

Example SKU combinations:

```
SKU-1 → 60" + Wood + Metal
SKU-2 → 72" + Wood + Wood
SKU-3 → 72" + Glass + Metal
```

Invalid combinations are prevented because only valid mappings exist in:

```
sku_option_value
```

---

## Tech Stack

* Java
* Spring Boot
* PostgreSQL
* Flyway
* Maven

---

## Project Structure

```
CatalogCraft
│
├ catalog-service
│   └ src/main/resources/db/migration
│        V1__create_category.sql
│        V2__create_product.sql
│        V3__create_product_option.sql
│        V4__create_product_option_value.sql
│        V5__create_sku.sql
│        V6__create_sku_option_value.sql
│
└ README.md
```

---

## Next Steps

Next modules planned for the platform:

* Search Service (Elasticsearch)
* Pricing Service
* Inventory Service
* Cart Service
* Frontend application
