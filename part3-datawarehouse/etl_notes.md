## ETL Decisions

### Decision 1 — Standardizing Date Formats
Problem: The raw dataset `retail_transactions.csv` uses inconsistent date formats such as `29/08/2023`, `12-12-2023`, and `2023-02-05`. This inconsistency prevents reliable sorting, filtering, and joining on date fields.
Resolution: All dates were converted into ISO format `YYYY-MM-DD`, and surrogate `date_id` keys were generated in `YYYYMMDD` integer format.

### Decision 2 — Normalizing Category Casing
Problem: Product category values appeared in mixed formats such as `electronics`, `Electronics`, and `ELECTRONICS`, causing duplicate dimension entries.
Resolution: All category values were standardized to Proper Case (e.g., `Electronics`, `Clothing`, `Groceries`) before loading into `dim_product`.

### Decision 3 — Handling Null or Missing Values
Problem: Some rows were missing product names or store cities. NULL values would break foreign key relationships and analytics accuracy.
Resolution: Missing lookup attributes were filled using fallback rules: product names inferred from product type, store cities corrected using known store mappings, or rows excluded if critical values were unrecoverable.
