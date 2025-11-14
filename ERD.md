# ERD (Entity Relationship Diagram) - Textual

Users (user_id PK)
|
+--< Orders (order_id PK, user_id FK)
      |
      +--< Order_Items (order_item_id PK, order_id FK, product_id FK)
Products (product_id PK)

Relationships:
- users (1) --- (N) orders
- orders (1) --- (N) order_items
- products (1) --- (N) order_items