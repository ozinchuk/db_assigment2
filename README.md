# db_assigment2

## Oprimization steps:

1) Indexation
   
   Since the query can use at most one index per table per range scan and we filter on order data and amount, the best desicion is to use complex index on order_data and amount

3) Query rewriting
   
  I changed WHERE YEAR(o.order_date) = 2024 to order_date >= '2024-01-01' AND order_date < '2025-01-01' for query to actually use indexing - if I didn't change it, query would have needed to apply     that function to every row, performing a full table scan

5) CTE
   
   I did not see the change in performance using CTE, and it made query more difficult to read.
