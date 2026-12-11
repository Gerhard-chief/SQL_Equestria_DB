# SQL Equestria

SQL Equestria is a T-SQL practice database for Microsoft SQL Server, inspired by *My Little Pony: Friendship Is Magic*. The first module follows two years at Sweet Apple Acres. Applejack harvests and buys produce, moves batches between storage places, makes jam and sunflower oil, and fills orders across Equestria.

The January 2024–December 2025 dataset contains **56,980 rows across 18 tables**. It includes 74 products, 4,801 batches, 29,700 stock movements, 2,283 orders and 2,324 deliveries. Prices are in bits. Weather, prices and travel times are fictional practice data.

## Quick start

1. Create an empty Microsoft SQL Server database named `SQL_Equestria` and select it in SQL Server Management Studio. The stock view references this database by name.
2. Run [create_farm.sql](./create_farm.sql) to create the `farm` and `MLP` schemas and their tables.
3. Run [insert_farm.sql](./insert_farm.sql) **once, as a single batch**. It expects empty tables and rolls back the load if a built-in check fails.
4. Run [farm.vw_current_stock.sql](./farm.vw_current_stock.sql) to create the stock view.

To see which products are on hand after the last recorded movement, run:

```sql
SELECT
    p.name_products,
    p.variety,
    sp.place_name,
    s.stock_quantity,
    p.base_unit
FROM farm.vw_current_stock AS s
JOIN farm.products AS p ON p.id_products = s.id_products
JOIN farm.storage_places AS sp ON sp.storage_place_id = s.storage_place_id
WHERE s.stock_quantity > 0
ORDER BY p.name_products, p.variety, sp.place_name;
```

## From harvest to handoff

**Inventory.** Each row in `farm.stock_movements` records one movement of one product batch at one storage place. Quantity is positive and uses the product’s base unit. The movement type supplies the sign. For example, harvesting 30 kg of Gala apples into the Main Barn and transferring 8 kg to the Cold Cellar leaves 22 kg in the barn and 8 kg in the cellar. The transfer keeps the batch ID and its harvest date. The stock view sums all batches for each product and storage place.

**Production and losses.** Making jam consumes ingredients and creates a new batch of jam. Pressing sunflower seeds works the same way. Separate movement types track spoilage, animal feed and household use, so you can explain why stock fell even on a day with no deliveries.

**Orders and sales.** Each order line stores the product, quantity, regular price and agreed unit price. An order can travel in several deliveries. To calculate revenue, multiply the quantity actually handed over in each delivered line by the agreed price for the same order and product. Use `farm.delivery.fact_delivery_date` to assign revenue to the reporting period. If Sugarcube Corner orders 10 jars and collects 6 in December and 4 in January, each month gets its share of the sale.

## Schema

| Area | Tables | What you can trace |
| --- | --- | --- |
| Inventory | `farm.products`, `farm.stock_batches`, `farm.storage_places`, `farm.movement_types`, `farm.stock_movements` | Varieties, batch age, receipts, transfers, production and losses |
| Orders | `farm.orders`, `farm.order_items`, `farm.order_status` | Who ordered each product, how much they ordered and the price they agreed to |
| Deliveries | `farm.delivery`, `farm.delivery_items`, `farm.delivery_status`, `farm.delivery_methods`, `farm.delivery_routes` | Products on each trip, courier, route, load capacity and handoff time |
| People and places | `MLP.employees`, `MLP.locations` | Buyers, sellers, couriers and locations, including external suppliers and destinations |
| Calendar and weather | `MLP.calendar`, `MLP.holidays`, `MLP.weather_daily` | Daily weather and holiday dates for exploring demand and delivery delays |

## Questions to explore

- Which apple varieties lost the most kilograms to spoilage in the weeks after harvest?
- How much revenue came from discounted products each month, using completed handoffs?
- Which routes had the longest delays between planned and actual handoff on snowy days?

The repository includes the current-stock view. Next steps are to verify the full load in SQL Server Express, reconcile batch balances with that view, and add a view for sales by delivery line.
