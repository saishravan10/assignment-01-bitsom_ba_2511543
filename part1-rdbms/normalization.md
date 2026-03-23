## Anomaly Analysis

### Insert Anomaly
Because customer details (name, email, city) are stored redundantly in every order row, inserting a new customer who has not yet placed an order is impossible without creating a fake order. For example, to add a new customer, we would be forced to create a dummy row like ORDXXXX with empty product fields. Rows such as ORD1027 and ORD1037 show repeated customer data for C002.

### Update Anomaly
If Priya Sharma (customer C002) changes her email, it must be updated in *every* row where she appears. For example, ORD1027, ORD1037, ORD1054, ORD1048, and ORD1147 all repeat priya@gmail.com. Failing to update any row results in inconsistency.

### Delete Anomaly
If the only order for a customer or sales rep is deleted, their information is lost entirely. For example, if ORD1185 (the only row for product P008 Webcam) is deleted, we lose the only reference to that product.

## Normalization Justification
A single denormalized table may appear simple, but it creates significant risks as data volume grows. In `orders_flat.csv`, customer names, emails, and cities repeat across dozens of rows; similarly, product details such as name, category, and price also repeat. This leads directly to update anomalies—changing the price of product P005 (Headphones) requires locating and modifying many rows. Any missed update results in inconsistent reporting or incorrect billing. Insert anomalies also appear because new customers, products, and sales representatives cannot be added without creating an order entry. This artificially ties entities that should be independent. Delete anomalies are equally problematic: deleting a single order row may erase the only record of a product or customer.

By normalizing to 3NF, we separate customers, products, sales reps, orders, and order items. Each table stores data about exactly one entity, eliminating redundancy and ensuring updates occur in one place. Queries become more efficient, data integrity improves, and scaling becomes easier. While normalization requires more tables, it dramatically reduces inconsistencies and operational risk, ultimately making the system *simpler* to maintain overall.
