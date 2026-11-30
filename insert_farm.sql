-- ==========================================
-- DATA INSERTION
-- ==========================================

-- 1. Movement Types
INSERT INTO farm.movement_types (name_movement_type, coefficient)
VALUES
    (N'Receipt', 1),
    (N'Issue', -1);

-- 2. Locations (Base + New ones for new employees)
INSERT INTO MLP.locations (name_location, city_location)
VALUES
    -- Ponyville
    (N'Sweet Apple Acres', N'Ponyville'),       -- ID 1
    (N'Golden Oak Library', N'Ponyville'),      -- ID 2
    (N'Carousel Boutique', N'Ponyville'),       -- ID 3
    (N'Sugarcube Corner', N'Ponyville'),        -- ID 4
    (N'Fluttershy''s Cottage', N'Ponyville'),   -- ID 5
    (N'Rock Farm (Pie Family)', N'Ponyville'),  -- ID 6
    
    -- Canterlot
    (N'Canterlot Castle', N'Canterlot'),        -- ID 7
    (N'Sparkle Residence', N'Canterlot'),       -- ID 8
    
    -- Cloudsdale
    (N'Cloudsdale', N'Cloudsdale'),             -- ID 9
    
    -- Others
    (N'Crystal Castle', N'Crystal Empire'),     -- ID 10
    (N'Appleloosa Orchard', N'Appleloosa'),     -- ID 11
    (N'Manehattan Apartment', N'Manehattan'),   -- ID 12
    (N'Zecora''s Hut', N'Everfree Forest'),     -- ID 13

    -- New locations added for supply chains
    (N'Cherry Hill Ranch', N'Dodge Junction'),  -- ID 14
    (N'Carrot Farm', N'Ponyville'),             -- ID 15
    (N'Hooffield Farms', N'Smokey Mountains');  -- ID 16

-- 3. Employees (Base + New suppliers)
INSERT INTO MLP.employees (name_employee, role_employee, id_location_employee, is_active)
VALUES
    -- Mane 6 & Spike
    (N'Twilight Sparkle', N'Princess / Librarian', 2, 1),
    (N'Applejack',        N'Farmer',               1, 1),
    (N'Rarity',           N'Fashion Designer',     3, 1),
    (N'Pinkie Pie',       N'Baker / Party Planner',4, 1),
    (N'Fluttershy',       N'Animal Caretaker',     5, 1),
    (N'Rainbow Dash',     N'Weather Manager',      9, 1),
    (N'Spike',            N'Assistant',            2, 1),

    -- Royalty & Family
    (N'Princess Celestia', N'Co-ruler',            7, 1),
    (N'Princess Luna',     N'Co-ruler',            7, 1),
    (N'Princess Cadance',  N'Princess',            10, 1),
    (N'Shining Armor',     N'Prince / Guard',      10, 1),
    (N'Granny Smith',      N'Family Matriarch',    1, 1),
    (N'Big McIntosh',      N'Farmer',              1, 1),
    (N'Apple Bloom',       N'Student / Helper',    1, 1),
    
    -- Others
    (N'Maud Pie',          N'Geologist',           6, 1),
    (N'Igneous Rock Pie',  N'Rock Farmer',         6, 1),
    (N'Braeburn',          N'Farmer',              11, 1),
    (N'Zecora',            N'Herbalist & Importer',13, 1),

    -- New Suppliers (Linked to IDs 14, 15, 16)
    (N'Cherry Jubilee',    N'Ranch Owner',         14, 1),
    (N'Carrot Top',        N'Farmer',              15, 1),
    (N'Hooffield Farmer',  N'Farmer',              16, 1);

-- 4. Storage Places (Internal barns for Sweet Apple Acres)
INSERT INTO farm.storage_places (place_name, capacity_kg)
VALUES
    (N'Main Barn', 5000),        -- ID 1
    (N'Cold Cellar', 2000),      -- ID 2
    (N'Hayloft', 1500),          -- ID 3
    (N'Quarantine Zone', 500);   -- ID 4

-- 5. Supply Locations (External providers)
INSERT INTO farm.counterparty_locations (name, location_type, city, region, description)
VALUES
    -- Fruit Orchards & Ranches
    (N'Sweet Apple Acres', N'Orchard', N'Ponyville', N'Central Equestria', N'Family orchard of the Apple family, main source of apples and some vegetables.'), -- ID 1
    (N'Appleloosa Orchard', N'Orchard', N'Appleloosa', N'Southern Equestria', N'Large apple orchard run by Braeburn, known for hardy southern apples.'), -- ID 2
    (N'Cherry Hill Ranch', N'Ranch', N'Dodge Junction', N'Southern Equestria', N'Cherry ranch owned by Cherry Jubilee, supplier of red and yellow cherries.'), -- ID 3
    
    -- Vegetable Farms
    (N'Carrot Farm', N'Farm', N'Ponyville', N'Central Equestria', N'Dedicated carrot farm, a key supplier of carrots for the Ponyville market.'), -- ID 4
    (N'Hooffield Farms', N'Farm', N'Smokey Mountains', N'Northern Equestria', N'Traditional family farm in the mountains, known for root vegetables and hardy crops.'), -- ID 5
    
    -- Processing & Regions
    (N'Northeastern Windmill', N'Windmill', N'Ponyville', N'Central Equestria', N'Windmill that processes grain into flour and bread, a staple food source.'), -- ID 6
    (N'Hearthlands Farms', N'Farm', N'Central Equestria', N'Central Equestria', N'Large agricultural region with multiple farming spots, bulk supplier of grains and vegetables.'), -- ID 7
    (N'White Tail Woods Farms', N'Farm', N'White Tail Woods', N'Western Equestria', N'Small farms in the woods, supplying forest berries and specialty crops.'), -- ID 8
    
    -- Importers
    (N'Zecora''s Hut', N'Importer', N'Everfree Forest', N'Everfree Forest', N'Exotic fruit and herb importer, source of rare ingredients like blood oranges.'), -- ID 9
   
   --Others
    (N'Sugarcube Corner', N'Bakery', N'Ponyville', N'Central Equestria', null),
    (N'Canterlot Castle', N'Castle', N'Canterlot', null, null),
    (N'Ponyville Market', N'Market', N'Ponyville', N'Central Equestria', null);

-- 6. Products (Full List)
INSERT INTO farm.products (
    name_products, variety, type_product, shelf_life_days, 
    retail_price, base_unit, storage_temp_min, storage_temp_max, storage_conditions
) VALUES 
    -- Apples (5)
    (N'Apple', N'Granny Smith', N'Fruit', 60, 2.50, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),
    (N'Apple', N'Red Delicious', N'Fruit', 45, 2.20, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),
    (N'Apple', N'Golden Delicious', N'Fruit', 45, 2.30, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),
    (N'Apple', N'Gala', N'Fruit', 50, 2.60, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),
    (N'Apple', N'Pink Lady', N'Fruit', 50, 2.80, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),

    -- Pears (4)
    (N'Pear', N'Conference', N'Fruit', 50, 2.80, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Pear', N'Abate Fetel', N'Fruit', 40, 3.50, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Pear', N'Williams', N'Fruit', 30, 2.90, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Pear', N'Blanquilla', N'Fruit', 45, 3.20, N'kg', 0.0, 4.0, N'Keep refrigerated'),

    -- Potatoes (4)
    (N'Potato', N'Russet', N'Vegetable', 30, 1.20, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),
    (N'Potato', N'Red', N'Vegetable', 35, 1.40, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),
    (N'Potato', N'White', N'Vegetable', 30, 1.30, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),
    (N'Potato', N'Baby', N'Vegetable', 20, 3.50, N'kg', 4.0, 10.0, N'Store in a cool, dark place'),

    -- Carrots (2)
    (N'Carrot', N'Standard', N'Vegetable', 14, 1.50, N'kg', 0.0, 2.0, N'Keep refrigerated, high humidity'),
    (N'Carrot', N'Baby', N'Vegetable', 10, 2.50, N'kg', 0.0, 2.0, N'Keep refrigerated, high humidity'),

    -- Onions (3)
    (N'Onion', N'Yellow', N'Vegetable', 60, 1.00, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),
    (N'Onion', N'Red', N'Vegetable', 50, 1.20, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),
    (N'Onion', N'White', N'Vegetable', 45, 1.10, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),

    -- Lettuce (3)
    (N'Lettuce', N'Romaine', N'Vegetable', 7, 1.80, N'piece', 0.0, 2.0, N'Keep refrigerated, wrap in damp cloth'),
    (N'Lettuce', N'Iceberg', N'Vegetable', 10, 1.50, N'piece', 0.0, 2.0, N'Keep refrigerated'),
    (N'Lettuce', N'Butterhead', N'Vegetable', 7, 2.20, N'piece', 0.0, 2.0, N'Keep refrigerated'),

    -- Tomatoes (3)
    (N'Tomato', N'Beefsteak', N'Vegetable', 10, 3.00, N'kg', 10.0, 18.0, N'Store at room temperature, away from direct sunlight'),
    (N'Tomato', N'Roma', N'Vegetable', 14, 2.50, N'kg', 10.0, 18.0, N'Store at room temperature'),
    (N'Tomato', N'Cherry', N'Vegetable', 10, 3.50, N'kg', 10.0, 18.0, N'Store at room temperature'),

    -- Cabbage (6)
    (N'Cabbage', N'White', N'Vegetable', 30, 1.00, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Cabbage', N'Red', N'Vegetable', 30, 1.20, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Cabbage', N'Savoy', N'Vegetable', 20, 1.50, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Broccoli', NULL, N'Vegetable', 14, 2.50, N'kg', 0.0, 4.0, N'Keep refrigerated, high humidity'),
    (N'Cauliflower', NULL, N'Vegetable', 14, 2.80, N'kg', 0.0, 4.0, N'Keep refrigerated'),
    (N'Brussels Sprouts', NULL, N'Vegetable', 20, 4.00, N'kg', 0.0, 4.0, N'Keep refrigerated'),

    -- Cucumbers (5)
    (N'Cucumber', N'English', N'Vegetable', 10, 1.50, N'piece', 10.0, 15.0, N'Keep refrigerated'),
    (N'Cucumber', N'Persian', N'Vegetable', 14, 3.50, N'kg', 10.0, 15.0, N'Keep refrigerated'),
    (N'Cucumber', N'Pickling', N'Vegetable', 7, 1.20, N'kg', 10.0, 15.0, N'Keep refrigerated'),
    (N'Cucumber', N'Lemon', N'Vegetable', 10, 2.50, N'kg', 10.0, 15.0, N'Keep refrigerated'),
    (N'Cucumber', N'Mini', N'Vegetable', 7, 3.00, N'kg', 10.0, 15.0, N'Keep refrigerated'),

    -- Corn (4)
    (N'Corn', N'Yellow', N'Vegetable', 5, 0.50, N'piece', 0.0, 4.0, N'Keep refrigerated, consume quickly'),
    (N'Corn', N'White', N'Vegetable', 5, 0.60, N'piece', 0.0, 4.0, N'Keep refrigerated, consume quickly'),
    (N'Corn', N'Bi-color', N'Vegetable', 5, 0.70, N'piece', 0.0, 4.0, N'Keep refrigerated, consume quickly'),
    (N'Corn', N'Red', N'Vegetable', 5, 1.50, N'piece', 0.0, 4.0, N'Keep refrigerated, premium variety'),

    -- Pumpkins (2)
    (N'Pumpkin', N'Regular', N'Vegetable', 60, 1.50, N'kg', 10.0, 15.0, N'Store in a cool, dry place'),
    (N'Pumpkin', N'Mini', N'Vegetable', 30, 2.00, N'piece', 10.0, 15.0, N'Store in a cool, dry place'),

    -- Beans (4)
    (N'Beans', N'Green', N'Vegetable', 7, 3.00, N'kg', 4.0, 8.0, N'Keep refrigerated'),
    (N'Beans', N'Yellow', N'Vegetable', 7, 3.20, N'kg', 4.0, 8.0, N'Keep refrigerated'),
    (N'Beans', N'Purple', N'Vegetable', 7, 3.50, N'kg', 4.0, 8.0, N'Keep refrigerated'),
    (N'Beans', N'French Filet', N'Vegetable', 10, 4.50, N'kg', 4.0, 8.0, N'Keep refrigerated'),

    -- Celery (1)
    (N'Celery', N'Stalk', N'Vegetable', 14, 1.50, N'piece', 0.0, 2.0, N'Keep refrigerated, high humidity'),

    -- Oranges (2)
    (N'Orange', N'Navel', N'Fruit', 30, 2.00, N'kg', 4.0, 10.0, N'Store in a cool, well-ventilated place'),
    (N'Orange', N'Blood Orange', N'Fruit', 30, 3.00, N'kg', 4.0, 10.0, N'Imported by Zecora, store in a cool place'),

    -- Cherries & Strawberries (3)
    (N'Cherry', N'Bing', N'Fruit', 7, 5.00, N'kg', 0.0, 2.0, N'Keep refrigerated, do not wash before storing'),
    (N'Cherry', N'Rainier', N'Fruit', 5, 7.00, N'kg', 0.0, 2.0, N'Premium variety, keep refrigerated'),
    (N'Strawberry', NULL, N'Berry', 3, 6.00, N'kg', 0.0, 2.0, N'Keep refrigerated, consume quickly');



-- ==========================================
-- STOCK MOVEMENTS (Simulating 2025)
-- ==========================================
INSERT INTO farm.stock_movements
    (date_move, id_products, quantity, id_employee, storage_place_id,
     id_movement_type, id_counterparty_location, movement_note)
SELECT v.moved_at,
       (SELECT p.id_products FROM farm.products AS p WHERE p.name_products = v.product AND p.variety = v.variety),
       v.qty,
       (SELECT e.id_employee FROM MLP.employees AS e WHERE e.name_employee = v.employee),
       (SELECT s.storage_place_id FROM farm.storage_places AS s WHERE s.place_name = v.store),
       (SELECT m.id_movement_type FROM farm.movement_types AS m WHERE m.name_movement_type = v.kind),
       CASE WHEN v.party IS NULL THEN NULL ELSE COALESCE(
           (SELECT c.id_counterparty_location FROM farm.counterparty_locations AS c WHERE c.name = v.party),
           -1) END, -- Missing named party must fail the foreign key in this seed database.
       v.note
FROM (VALUES
    (N'2025-09-01T08:00:00', N'Apple', N'Gala', 500, N'Applejack', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-09-01T09:00:00', N'Apple', N'Gala', 100, N'Applejack', N'Main Barn', N'Issue', NULL, N'Transfer 01'),
    (N'2025-09-01T10:00:00', N'Apple', N'Gala', 100, N'Applejack', N'Cold Cellar', N'Receipt', NULL, N'Transfer 01'),
    (N'2025-09-02T11:00:00', N'Apple', N'Gala', 100, N'Applejack', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-09-04T08:00:00', N'Apple', N'Granny Smith', 72, N'Big McIntosh', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-09-04T09:00:00', N'Apple', N'Granny Smith', 12, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Transfer 02'),
    (N'2025-09-04T10:00:00', N'Apple', N'Granny Smith', 12, N'Big McIntosh', N'Cold Cellar', N'Receipt', NULL, N'Transfer 02'),
    (N'2025-09-05T11:00:00', N'Apple', N'Granny Smith', 31, N'Big McIntosh', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-09-07T08:00:00', N'Apple', N'Red Delicious', 74, N'Applejack', N'Main Barn', N'Receipt', N'Appleloosa Orchard', N'Delivery'),
    (N'2025-09-07T09:00:00', N'Apple', N'Red Delicious', 12, N'Applejack', N'Main Barn', N'Issue', NULL, N'Transfer 03'),
    (N'2025-09-07T10:00:00', N'Apple', N'Red Delicious', 12, N'Applejack', N'Cold Cellar', N'Receipt', NULL, N'Transfer 03'),
    (N'2025-09-08T11:00:00', N'Apple', N'Red Delicious', 32, N'Applejack', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-09-10T08:00:00', N'Pear', N'Conference', 76, N'Big McIntosh', N'Main Barn', N'Receipt', N'Hearthlands Farms', N'Delivery'),
    (N'2025-09-10T09:00:00', N'Pear', N'Conference', 12, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Transfer 04'),
    (N'2025-09-10T10:00:00', N'Pear', N'Conference', 12, N'Big McIntosh', N'Cold Cellar', N'Receipt', NULL, N'Transfer 04'),
    (N'2025-09-11T11:00:00', N'Pear', N'Conference', 33, N'Big McIntosh', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-09-16T08:00:00', N'Carrot', N'Standard', 80, N'Big McIntosh', N'Main Barn', N'Receipt', N'Carrot Farm', N'Delivery'),
    (N'2025-09-16T09:00:00', N'Carrot', N'Standard', 12, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Transfer 06'),
    (N'2025-09-16T10:00:00', N'Carrot', N'Standard', 12, N'Big McIntosh', N'Cold Cellar', N'Receipt', NULL, N'Transfer 06'),
    (N'2025-09-17T11:00:00', N'Carrot', N'Standard', 35, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-09-19T08:00:00', N'Onion', N'Yellow', 82, N'Applejack', N'Main Barn', N'Receipt', N'Hearthlands Farms', N'Delivery'),
    (N'2025-09-19T09:00:00', N'Onion', N'Yellow', 12, N'Applejack', N'Main Barn', N'Issue', NULL, N'Transfer 07'),
    (N'2025-09-19T10:00:00', N'Onion', N'Yellow', 12, N'Applejack', N'Cold Cellar', N'Receipt', NULL, N'Transfer 07'),
    (N'2025-09-20T11:00:00', N'Onion', N'Yellow', 36, N'Applejack', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-09-22T08:00:00', N'Cabbage', N'White', 84, N'Big McIntosh', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-09-22T09:00:00', N'Cabbage', N'White', 12, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Transfer 08'),
    (N'2025-09-22T10:00:00', N'Cabbage', N'White', 12, N'Big McIntosh', N'Cold Cellar', N'Receipt', NULL, N'Transfer 08'),
    (N'2025-09-23T11:00:00', N'Cabbage', N'White', 37, N'Big McIntosh', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-09-25T08:00:00', N'Pumpkin', N'Regular', 86, N'Applejack', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-09-25T09:00:00', N'Pumpkin', N'Regular', 12, N'Applejack', N'Main Barn', N'Issue', NULL, N'Transfer 05'),
    (N'2025-09-25T10:00:00', N'Pumpkin', N'Regular', 12, N'Applejack', N'Cold Cellar', N'Receipt', NULL, N'Transfer 05'),
    (N'2025-09-26T11:00:00', N'Pumpkin', N'Regular', 38, N'Applejack', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-09-28T08:00:00', N'Orange', N'Blood Orange', 88, N'Big McIntosh', N'Main Barn', N'Receipt', N'Zecora''s Hut', N'Delivery'),
    (N'2025-09-29T11:00:00', N'Orange', N'Blood Orange', 39, N'Big McIntosh', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-10-01T08:00:00', N'Potato', N'Red', 90, N'Applejack', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-10-02T11:00:00', N'Potato', N'Red', 40, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-10-04T08:00:00', N'Apple', N'Pink Lady', 92, N'Big McIntosh', N'Main Barn', N'Receipt', N'Appleloosa Orchard', N'Delivery'),
    (N'2025-10-05T11:00:00', N'Apple', N'Pink Lady', 92, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-10-07T08:00:00', N'Apple', N'Gala', 94, N'Applejack', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-10-08T11:00:00', N'Apple', N'Gala', 42, N'Applejack', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-10-09T08:00:00', N'Apple', N'Gala', 2, N'Applejack', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-09T12:00:00', N'Apple', N'Gala', 10, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-10-10T08:00:00', N'Apple', N'Granny Smith', 96, N'Big McIntosh', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-10-11T11:00:00', N'Apple', N'Granny Smith', 43, N'Big McIntosh', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-10-12T08:00:00', N'Apple', N'Granny Smith', 2, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-13T08:00:00', N'Apple', N'Red Delicious', 98, N'Applejack', N'Main Barn', N'Receipt', N'Appleloosa Orchard', N'Delivery'),
    (N'2025-10-14T11:00:00', N'Apple', N'Red Delicious', 44, N'Applejack', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-10-15T08:00:00', N'Apple', N'Red Delicious', 2, N'Applejack', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-16T08:00:00', N'Pear', N'Conference', 100, N'Big McIntosh', N'Main Barn', N'Receipt', N'Hearthlands Farms', N'Delivery'),
    (N'2025-10-17T11:00:00', N'Pear', N'Conference', 45, N'Big McIntosh', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-10-18T08:00:00', N'Pear', N'Conference', 2, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-22T08:00:00', N'Carrot', N'Standard', 104, N'Big McIntosh', N'Main Barn', N'Receipt', N'Carrot Farm', N'Delivery'),
    (N'2025-10-23T11:00:00', N'Carrot', N'Standard', 47, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-10-24T08:00:00', N'Carrot', N'Standard', 2, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-25T08:00:00', N'Onion', N'Yellow', 106, N'Applejack', N'Main Barn', N'Receipt', N'Hearthlands Farms', N'Delivery'),
    (N'2025-10-26T11:00:00', N'Onion', N'Yellow', 48, N'Applejack', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-10-27T08:00:00', N'Potato', N'Russet', 120, N'Applejack', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-10-27T08:00:00', N'Onion', N'Yellow', 2, N'Applejack', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-27T12:00:00', N'Onion', N'Yellow', 10, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-10-28T08:00:00', N'Cabbage', N'White', 108, N'Big McIntosh', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-10-28T11:00:00', N'Potato', N'Russet', 60, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-10-29T11:00:00', N'Cabbage', N'White', 49, N'Big McIntosh', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-10-30T08:00:00', N'Cabbage', N'White', 2, N'Big McIntosh', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-10-31T08:00:00', N'Pumpkin', N'Regular', 110, N'Applejack', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-11-01T11:00:00', N'Pumpkin', N'Regular', 50, N'Applejack', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-11-03T08:00:00', N'Orange', N'Blood Orange', 112, N'Big McIntosh', N'Main Barn', N'Receipt', N'Zecora''s Hut', N'Delivery'),
    (N'2025-11-04T11:00:00', N'Orange', N'Blood Orange', 51, N'Big McIntosh', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-11-06T08:00:00', N'Potato', N'Red', 114, N'Applejack', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-11-07T11:00:00', N'Potato', N'Red', 52, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-11-09T08:00:00', N'Apple', N'Pink Lady', 116, N'Big McIntosh', N'Main Barn', N'Receipt', N'Appleloosa Orchard', N'Delivery'),
    (N'2025-11-10T11:00:00', N'Apple', N'Pink Lady', 116, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-11-12T08:00:00', N'Apple', N'Gala', 118, N'Applejack', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-11-13T11:00:00', N'Apple', N'Gala', 31, N'Applejack', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-11-14T12:00:00', N'Apple', N'Gala', 10, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-11-15T08:00:00', N'Apple', N'Granny Smith', 120, N'Big McIntosh', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-11-16T11:00:00', N'Apple', N'Granny Smith', 32, N'Big McIntosh', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-11-18T08:00:00', N'Apple', N'Red Delicious', 122, N'Applejack', N'Main Barn', N'Receipt', N'Appleloosa Orchard', N'Delivery'),
    (N'2025-11-19T11:00:00', N'Apple', N'Red Delicious', 33, N'Applejack', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-11-21T08:00:00', N'Pear', N'Conference', 124, N'Big McIntosh', N'Main Barn', N'Receipt', N'Hearthlands Farms', N'Delivery'),
    (N'2025-11-22T11:00:00', N'Pear', N'Conference', 34, N'Big McIntosh', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-11-27T08:00:00', N'Carrot', N'Standard', 128, N'Big McIntosh', N'Main Barn', N'Receipt', N'Carrot Farm', N'Delivery'),
    (N'2025-11-28T11:00:00', N'Carrot', N'Standard', 36, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-11-30T08:00:00', N'Onion', N'Yellow', 130, N'Applejack', N'Main Barn', N'Receipt', N'Hearthlands Farms', N'Delivery'),
    (N'2025-12-01T11:00:00', N'Onion', N'Yellow', 37, N'Applejack', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-12-03T08:00:00', N'Potato', N'Russet', 120, N'Applejack', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-12-03T08:00:00', N'Cabbage', N'White', 132, N'Big McIntosh', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-12-04T11:00:00', N'Potato', N'Russet', 60, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-12-04T11:00:00', N'Cabbage', N'White', 38, N'Big McIntosh', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-12-05T08:00:00', N'Potato', N'Russet', 2, N'Applejack', N'Main Barn', N'Issue', NULL, N'Spoilage'),
    (N'2025-12-06T08:00:00', N'Pumpkin', N'Regular', 134, N'Applejack', N'Main Barn', N'Receipt', N'Sweet Apple Acres', N'Delivery'),
    (N'2025-12-07T11:00:00', N'Pumpkin', N'Regular', 39, N'Applejack', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-12-09T08:00:00', N'Orange', N'Blood Orange', 136, N'Big McIntosh', N'Main Barn', N'Receipt', N'Zecora''s Hut', N'Delivery'),
    (N'2025-12-10T11:00:00', N'Orange', N'Blood Orange', 40, N'Big McIntosh', N'Main Barn', N'Issue', N'Sugarcube Corner', N'Sale'),
    (N'2025-12-11T12:00:00', N'Orange', N'Blood Orange', 10, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-12-12T08:00:00', N'Potato', N'Red', 138, N'Applejack', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-12-13T11:00:00', N'Potato', N'Red', 41, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale'),
    (N'2025-12-15T08:00:00', N'Apple', N'Pink Lady', 140, N'Big McIntosh', N'Main Barn', N'Receipt', N'Appleloosa Orchard', N'Delivery'),
    (N'2025-12-16T11:00:00', N'Apple', N'Pink Lady', 140, N'Big McIntosh', N'Main Barn', N'Issue', N'Ponyville Market', N'Sale'),
    (N'2025-12-18T08:00:00', N'Potato', N'Russet', 120, N'Applejack', N'Main Barn', N'Receipt', N'Hooffield Farms', N'Delivery'),
    (N'2025-12-19T11:00:00', N'Potato', N'Russet', 60, N'Applejack', N'Main Barn', N'Issue', N'Canterlot Castle', N'Sale')
) AS v(moved_at, product, variety, qty, employee, store, kind, party, note);
