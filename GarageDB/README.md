# GarageDB – Car Parts Inventory

A small SQL Server database built from parts I've used on my own car repairs (VW Passat, Suzuki Swift, Toyota Aristo, BMW E90). Prices are approximate.

## What it covers
- Creating a database and table with a primary key
- Inserting 13 records
- Updating a record by ID
- Two views: `vw_ExpensiveParts` (over €100) and `vw_CheapParts` (under €100)
- Changing a view with `ALTER VIEW`
- A stored procedure with a parameter: `GetByCarModel`

## Example 
```sql
EXEC GetByCarModel 'Swift';
```

## Next steps
Add a Cars table and an Orders table linked with foreign keys, then practise joins.