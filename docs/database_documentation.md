# Database Documentation

## Tables

| # | Table | Purpose |
|---|---|---|
| 1 | branches | Real estate agency branches |
| 2 | sellers | People offering properties |
| 3 | buyers | Potential and actual buyers |
| 4 | agents | Agency employees responsible for listings and deals |
| 5 | property_types | Categories of real estate |
| 6 | properties | Main property information |
| 7 | property_addresses | Location details for each property |
| 8 | property_features | Features belonging to properties |
| 9 | listings | Sale and rental advertisements |
| 10 | viewing_appointments | Scheduled property viewings |
| 11 | deals | Sale and rental transactions |
| 12 | deal_participants | Seller and buyer roles in a deal |
| 13 | payments | Payments connected to deals |
| 14 | commissions | Agent commission details |
| 15 | reviews | Buyer ratings and comments about agents |

## Relationships and key rules
- `agents.branch_id` references `branches.branch_id`.
- `properties.seller_id` references `sellers.seller_id`.
- `properties.property_type_id` references `property_types.property_type_id`.
- `property_addresses.property_id` references `properties.property_id` and is unique.
- `property_features.property_id` references `properties.property_id`.
- `listings` references both `properties` and `agents`.
- `viewing_appointments` references `listings`, `buyers` and `agents`.
- `deals` references `listings` and `agents`.
- `deal_participants` references `deals`; a participant is either a seller or a buyer.
- `payments` and `commissions` reference `deals`; commissions also reference `agents`.
- `reviews` reference `buyers`, `agents` and optionally `deals`.

## Integrity rules
The table definitions include primary keys, foreign keys, unique constraints, check constraints and default values. Examples include positive property area and listing price, valid listing/deal/payment statuses, ratings from 1 to 5, and commission rates from 0 to 100.

## Indexes
The project creates indexes for property sellers, listing agents and listing statuses, appointment dates, deal dates and payment deal IDs.

## Execution order
1. Run `database/01_create_tables.sql`.
2. Run `database/02_insert_data.sql`.
3. Run `database/03_constraints.sql`.

Run the scripts in a new/empty database to avoid `already exists` errors.
