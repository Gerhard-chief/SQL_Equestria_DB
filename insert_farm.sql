-- Initial data for freshly created SQL_Equestria tables (IDENTITY starts at 1).
-- Run the whole file once after CREATE TABLE. Dates belong to the training dataset.

INSERT INTO MLP.locations (name_location, city_location, region, street_location, location_type, description_location)
VALUES
    (N'Sweet Apple Acres', N'Ponyville', N'Central Equestria', NULL, N'Orchard', N'Family orchard of the Apple family, main source of apples and some vegetables.'),  -- 1
    (N'Golden Oak Library', N'Ponyville', NULL, NULL, NULL, NULL),  -- 2
    (N'Carousel Boutique', N'Ponyville', NULL, NULL, NULL, NULL),  -- 3
    (N'Sugarcube Corner', N'Ponyville', N'Central Equestria', NULL, N'Bakery', NULL),  -- 4
    (N'Fluttershy''s Cottage', N'Ponyville', NULL, NULL, NULL, NULL),  -- 5
    (N'Rock Farm (Pie Family)', NULL, NULL, NULL, NULL, NULL),  -- 6
    (N'Canterlot Castle', N'Canterlot', NULL, NULL, N'Castle', NULL),  -- 7
    (N'Sparkle Residence', N'Canterlot', NULL, NULL, NULL, NULL),  -- 8
    (N'Cloudsdale', N'Cloudsdale', NULL, NULL, NULL, NULL),  -- 9
    (N'Crystal Castle', N'Crystal Empire', NULL, NULL, NULL, NULL),  -- 10
    (N'Appleloosa Orchard', N'Appleloosa', N'Southern Equestria', NULL, N'Orchard', N'Large apple orchard run by Braeburn, known for hardy southern apples.'),  -- 11
    (N'Manehattan Apartment', N'Manehattan', NULL, NULL, NULL, NULL),  -- 12
    (N'Zecora''s Hut', NULL, N'Everfree Forest', NULL, N'Importer', N'Exotic fruit and herb importer, source of rare ingredients like blood oranges.'),  -- 13
    (N'Cherry Hill Ranch', N'Dodge Junction', N'Southern Equestria', NULL, N'Ranch', N'Cherry ranch owned by Cherry Jubilee, supplier of red and yellow cherries.'),  -- 14
    (N'Carrot Farm', N'Ponyville', N'Central Equestria', NULL, N'Farm', N'Dedicated carrot farm, a key supplier of carrots for the Ponyville market.'),  -- 15
    (N'Hooffield Farms', NULL, N'Northern Equestria', NULL, N'Farm', N'Traditional family farm in the mountains, known for root vegetables and hardy crops.'),  -- 16
    (N'Northeastern Windmill', N'Ponyville', N'Central Equestria', NULL, N'Windmill', N'Windmill that processes grain into flour and bread, a staple food source.'),  -- 17
    (N'Hearthlands Farms', NULL, N'Central Equestria', NULL, N'Farm', N'Large agricultural region with multiple farming spots, bulk supplier of grains and vegetables.'),  -- 18
    (N'White Tail Woods Farms', NULL, N'Western Equestria', NULL, N'Farm', N'Small farms in the woods, supplying forest berries and specialty crops.'),  -- 19
    (N'Ponyville Market', N'Ponyville', N'Central Equestria', NULL, N'Market', NULL),  -- 20
    (N'Rainbow Dash''s Cloud House', N'Ponyville', NULL, NULL, N'Residence', NULL),  -- 21
    (N'Castle of Friendship', N'Ponyville', NULL, NULL, N'Castle', NULL),  -- 22
    (N'School of Friendship', N'Ponyville', NULL, NULL, N'School', NULL),  -- 23
    (N'Ponyville Schoolhouse', N'Ponyville', NULL, NULL, N'School', NULL),  -- 24
    (N'Ponyville Hospital', N'Ponyville', NULL, NULL, N'Hospital', NULL),  -- 25
    (N'Ponyville Town Hall', N'Ponyville', NULL, NULL, N'Town Hall', NULL),  -- 26
    (N'Ponyville Day Spa', N'Ponyville', NULL, NULL, N'Spa', NULL),  -- 27
    (N'The Tasty Treat', N'Canterlot', NULL, N'Restaurant Row', N'Restaurant', NULL),  -- 28
    (N'Canterlot Carousel', N'Canterlot', NULL, NULL, N'Boutique', NULL),  -- 29
    (N'Rarity For You', N'Manehattan', NULL, N'Saddle Row', N'Boutique', NULL),  -- 30
    (N'Maud Pie''s Crystal Cave', NULL, NULL, NULL, N'Residence', NULL);  -- 31

INSERT INTO MLP.employees (name_employee, role_employee, id_location_employee)
VALUES
    (N'Twilight Sparkle', N'Princess / Librarian', 22),  -- 1: Castle of Friendship
    (N'Applejack', N'Farmer', 1),  -- 2: Sweet Apple Acres
    (N'Rarity', N'Fashion Designer', 3),  -- 3: Carousel Boutique
    (N'Pinkie Pie', N'Baker / Party Planner', 4),  -- 4: Sugarcube Corner
    (N'Fluttershy', N'Animal Caretaker', 5),  -- 5: Fluttershy's Cottage
    (N'Rainbow Dash', N'Weather Manager', 21),  -- 6: Rainbow Dash's Cloud House
    (N'Spike', N'Assistant', 22),  -- 7: Castle of Friendship
    (N'Princess Celestia', N'Co-ruler', 7),  -- 8: Canterlot Castle
    (N'Princess Luna', N'Co-ruler', 7),  -- 9: Canterlot Castle
    (N'Princess Cadance', N'Princess', 10),  -- 10: Crystal Castle
    (N'Shining Armor', N'Prince / Guard', 10),  -- 11: Crystal Castle
    (N'Granny Smith', N'Family Matriarch', 1),  -- 12: Sweet Apple Acres
    (N'Big McIntosh', N'Farmer', 1),  -- 13: Sweet Apple Acres
    (N'Apple Bloom', N'Student / Helper', 1),  -- 14: Sweet Apple Acres
    (N'Maud Pie', N'Geologist', 31),  -- 15: Maud Pie's Crystal Cave
    (N'Igneous Rock Pie', N'Rock Farmer', 6),  -- 16: Rock Farm (Pie Family)
    (N'Braeburn', N'Farmer', 11),  -- 17: Appleloosa Orchard
    (N'Zecora', N'Herbalist & Importer', 13),  -- 18: Zecora's Hut
    (N'Cherry Jubilee', N'Ranch Owner', 14),  -- 19: Cherry Hill Ranch
    (N'Carrot Top', N'Farmer', 15),  -- 20: Carrot Farm
    (N'Hooffield Farmer', N'Farmer', 16),  -- 21: Hooffield Farms
    (N'Mrs. Cake', N'Baker', 4),  -- 22: Sugarcube Corner
    (N'Saffron Masala', N'Chef', 28),  -- 23: The Tasty Treat
    (N'Cloudy Quartz', N'Rock farmer', 6),  -- 24: Rock Farm (Pie Family)
    (N'Limestone Pie', N'Rock farm manager', 6),  -- 25: Rock Farm (Pie Family)
    (N'Marble Pie', N'Rock farmer', 6),  -- 26: Rock Farm (Pie Family)
    (N'Mr. Cake', N'Baker', 4),  -- 27: Sugarcube Corner
    (N'Coriander Cumin', N'Restaurateur', 28),  -- 28: The Tasty Treat
    (N'Cheerilee', N'Teacher', 24);  -- 29: Ponyville Schoolhouse

INSERT INTO farm.products (name_products, variety, type_product, shelf_life_days, retail_price, base_unit, storage_temp_min, storage_temp_max, storage_conditions)
VALUES
    (N'Apple', N'Granny Smith', N'Fruit', 60, 2.5, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),  -- 1
    (N'Apple', N'Red Delicious', N'Fruit', 45, 2.2, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),  -- 2
    (N'Apple', N'Golden Delicious', N'Fruit', 45, 2.3, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),  -- 3
    (N'Apple', N'Gala', N'Fruit', 50, 2.6, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),  -- 4
    (N'Apple', N'Pink Lady', N'Fruit', 50, 2.8, N'kg', 0.0, 4.0, N'Store in a cool, dark place'),  -- 5
    (N'Pear', N'Conference', N'Fruit', 50, 2.8, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 6
    (N'Pear', N'Abate Fetel', N'Fruit', 40, 3.5, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 7
    (N'Pear', N'Williams', N'Fruit', 30, 2.9, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 8
    (N'Pear', N'Blanquilla', N'Fruit', 45, 3.2, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 9
    (N'Potato', N'Russet', N'Vegetable', 30, 1.2, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),  -- 10
    (N'Potato', N'Red', N'Vegetable', 35, 1.4, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),  -- 11
    (N'Potato', N'White', N'Vegetable', 30, 1.3, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),  -- 12
    (N'Potato', N'Baby', N'Vegetable', 20, 3.5, N'kg', 4.0, 10.0, N'Store in a cool, dark place'),  -- 13
    (N'Carrot', N'Standard', N'Vegetable', 14, 1.5, N'kg', 0.0, 2.0, N'Keep refrigerated, high humidity'),  -- 14
    (N'Carrot', N'Baby', N'Vegetable', 10, 2.5, N'kg', 0.0, 2.0, N'Keep refrigerated, high humidity'),  -- 15
    (N'Onion', N'Yellow', N'Vegetable', 60, 1.0, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),  -- 16
    (N'Onion', N'Red', N'Vegetable', 50, 1.2, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),  -- 17
    (N'Onion', N'White', N'Vegetable', 45, 1.1, N'kg', 4.0, 10.0, N'Store in a dark, dry, well-ventilated place'),  -- 18
    (N'Lettuce', N'Romaine', N'Vegetable', 7, 1.8, N'piece', 0.0, 2.0, N'Keep refrigerated, wrap in damp cloth'),  -- 19
    (N'Lettuce', N'Iceberg', N'Vegetable', 10, 1.5, N'piece', 0.0, 2.0, N'Keep refrigerated'),  -- 20
    (N'Lettuce', N'Butterhead', N'Vegetable', 7, 2.2, N'piece', 0.0, 2.0, N'Keep refrigerated'),  -- 21
    (N'Tomato', N'Beefsteak', N'Vegetable', 10, 3.0, N'kg', 10.0, 18.0, N'Store at room temperature, away from direct sunlight'),  -- 22
    (N'Tomato', N'Roma', N'Vegetable', 14, 2.5, N'kg', 10.0, 18.0, N'Store at room temperature'),  -- 23
    (N'Tomato', N'Cherry', N'Vegetable', 10, 3.5, N'kg', 10.0, 18.0, N'Store at room temperature'),  -- 24
    (N'Cabbage', N'White', N'Vegetable', 30, 1.0, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 25
    (N'Cabbage', N'Red', N'Vegetable', 30, 1.2, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 26
    (N'Cabbage', N'Savoy', N'Vegetable', 20, 1.5, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 27
    (N'Broccoli', NULL, N'Vegetable', 14, 2.5, N'kg', 0.0, 4.0, N'Keep refrigerated, high humidity'),  -- 28
    (N'Cauliflower', NULL, N'Vegetable', 14, 2.8, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 29
    (N'Brussels Sprouts', NULL, N'Vegetable', 20, 4.0, N'kg', 0.0, 4.0, N'Keep refrigerated'),  -- 30
    (N'Cucumber', N'English', N'Vegetable', 10, 1.5, N'piece', 10.0, 15.0, N'Keep refrigerated'),  -- 31
    (N'Cucumber', N'Persian', N'Vegetable', 14, 3.5, N'kg', 10.0, 15.0, N'Keep refrigerated'),  -- 32
    (N'Cucumber', N'Pickling', N'Vegetable', 7, 1.2, N'kg', 10.0, 15.0, N'Keep refrigerated'),  -- 33
    (N'Cucumber', N'Lemon', N'Vegetable', 10, 2.5, N'kg', 10.0, 15.0, N'Keep refrigerated'),  -- 34
    (N'Cucumber', N'Mini', N'Vegetable', 7, 3.0, N'kg', 10.0, 15.0, N'Keep refrigerated'),  -- 35
    (N'Corn', N'Yellow', N'Vegetable', 5, 0.5, N'piece', 0.0, 4.0, N'Keep refrigerated, consume quickly'),  -- 36
    (N'Corn', N'White', N'Vegetable', 5, 0.6, N'piece', 0.0, 4.0, N'Keep refrigerated, consume quickly'),  -- 37
    (N'Corn', N'Bi-color', N'Vegetable', 5, 0.7, N'piece', 0.0, 4.0, N'Keep refrigerated, consume quickly'),  -- 38
    (N'Corn', N'Red', N'Vegetable', 5, 1.5, N'piece', 0.0, 4.0, N'Keep refrigerated, premium variety'),  -- 39
    (N'Pumpkin', N'Regular', N'Vegetable', 60, 1.5, N'kg', 10.0, 15.0, N'Store in a cool, dry place'),  -- 40
    (N'Pumpkin', N'Mini', N'Vegetable', 30, 2.0, N'piece', 10.0, 15.0, N'Store in a cool, dry place'),  -- 41
    (N'Beans', N'Green', N'Vegetable', 7, 3.0, N'kg', 4.0, 8.0, N'Keep refrigerated'),  -- 42
    (N'Beans', N'Yellow', N'Vegetable', 7, 3.2, N'kg', 4.0, 8.0, N'Keep refrigerated'),  -- 43
    (N'Beans', N'Purple', N'Vegetable', 7, 3.5, N'kg', 4.0, 8.0, N'Keep refrigerated'),  -- 44
    (N'Beans', N'French Filet', N'Vegetable', 10, 4.5, N'kg', 4.0, 8.0, N'Keep refrigerated'),  -- 45
    (N'Celery', N'Stalk', N'Vegetable', 14, 1.5, N'piece', 0.0, 2.0, N'Keep refrigerated, high humidity'),  -- 46
    (N'Orange', N'Navel', N'Fruit', 30, 2.0, N'kg', 4.0, 10.0, N'Store in a cool, well-ventilated place'),  -- 47
    (N'Orange', N'Blood Orange', N'Fruit', 30, 3.0, N'kg', 4.0, 10.0, N'Imported by Zecora, store in a cool place'),  -- 48
    (N'Cherry', N'Bing', N'Fruit', 7, 5.0, N'kg', 0.0, 2.0, N'Keep refrigerated, do not wash before storing'),  -- 49
    (N'Cherry', N'Rainier', N'Fruit', 5, 7.0, N'kg', 0.0, 2.0, N'Premium variety, keep refrigerated'),  -- 50
    (N'Strawberry', NULL, N'Berry', 3, 6.0, N'kg', 0.0, 2.0, N'Keep refrigerated, consume quickly');  -- 51

INSERT INTO farm.storage_places (place_name, capacity_kg)
VALUES
    (N'Main Barn', 5000),
    (N'Cold Cellar', 2000),
    (N'Hayloft', 1500),
    (N'Quarantine Zone', 500);

INSERT INTO farm.movement_types (name_movement_type, coefficient)
VALUES
    (N'Receipt', 1),
    (N'Issue', -1),
    (N'Transfer Out', -1),
    (N'Transfer In', 1),
    (N'Spoilage', -1);

INSERT INTO farm.order_status (name_status)
VALUES
    (N'Completed'),
    (N'Open'),
    (N'Partially Delivered'),
    (N'In Transit'),
    (N'Cancelled');

INSERT INTO farm.delivery_status (name_status)
VALUES
    (N'Delivered'),
    (N'Planned'),
    (N'In Transit'),
    (N'Cancelled');

INSERT INTO farm.orders (order_date, id_employee_seller, id_employee_customer, id_order_status)
VALUES
    (N'2025-09-01T08:00:00', 2, 4, 1),  -- 1: Pinkie Pie, pie filling
    (N'2025-09-03T08:00:00', 2, 23, 1),  -- 2: Saffron Masala, restaurant kitchen
    (N'2025-09-05T08:00:00', 2, 1, 1),  -- 3: Twilight Sparkle, soup for the castle kitchen
    (N'2025-09-08T08:00:00', 2, 22, 1),  -- 4: Mrs. Cake, pumpkin and apple pies
    (N'2025-09-10T08:00:00', 2, 28, 1),  -- 5: Coriander Cumin, restaurant kitchen
    (N'2025-09-12T08:00:00', 2, 5, 1),  -- 6: Fluttershy, cottage pantry
    (N'2025-09-15T08:00:00', 2, 27, 1),  -- 7: Mr. Cake, tart toppings
    (N'2025-09-17T08:00:00', 2, 23, 1),  -- 8: Saffron Masala, restaurant kitchen
    (N'2025-09-19T08:00:00', 2, 3, 1),  -- 9: Rarity, household groceries
    (N'2025-09-22T08:00:00', 2, 4, 1),  -- 10: Pinkie Pie, pie filling
    (N'2025-09-24T08:00:00', 2, 28, 1),  -- 11: Coriander Cumin, restaurant kitchen
    (N'2025-09-26T08:00:00', 2, 9, 1),  -- 12: Princess Luna, castle kitchen
    (N'2025-09-29T08:00:00', 2, 22, 1),  -- 13: Mrs. Cake, pumpkin and apple pies
    (N'2025-10-01T08:00:00', 2, 23, 1),  -- 14: Saffron Masala, restaurant kitchen
    (N'2025-10-03T08:00:00', 2, 25, 1),  -- 15: Limestone Pie, rock farm family supper
    (N'2025-10-06T08:00:00', 2, 27, 1),  -- 16: Mr. Cake, tart toppings
    (N'2025-10-08T08:00:00', 2, 28, 1),  -- 17: Coriander Cumin, restaurant kitchen
    (N'2025-10-10T08:00:00', 2, 29, 1),  -- 18: Cheerilee, class fruit snack
    (N'2025-10-13T08:00:00', 2, 4, 1),  -- 19: Pinkie Pie, pie filling
    (N'2025-10-15T08:00:00', 2, 23, 1),  -- 20: Saffron Masala, restaurant kitchen
    (N'2025-10-17T08:00:00', 2, 15, 1),  -- 21: Maud Pie, household soup
    (N'2025-10-20T08:00:00', 2, 22, 1),  -- 22: Mrs. Cake, pumpkin and apple pies
    (N'2025-10-22T08:00:00', 2, 28, 1),  -- 23: Coriander Cumin, restaurant kitchen
    (N'2025-10-24T08:00:00', 2, 1, 1),  -- 24: Twilight Sparkle, soup for the castle kitchen
    (N'2025-10-27T08:00:00', 2, 27, 1),  -- 25: Mr. Cake, tart toppings
    (N'2025-10-29T08:00:00', 2, 23, 1),  -- 26: Saffron Masala, restaurant kitchen
    (N'2025-10-31T08:00:00', 2, 5, 1),  -- 27: Fluttershy, cottage pantry
    (N'2025-11-03T08:00:00', 2, 4, 1),  -- 28: Pinkie Pie, pie filling
    (N'2025-11-05T08:00:00', 2, 28, 1),  -- 29: Coriander Cumin, restaurant kitchen
    (N'2025-11-07T08:00:00', 2, 3, 1),  -- 30: Rarity, household groceries
    (N'2025-11-10T08:00:00', 2, 22, 1),  -- 31: Mrs. Cake, pumpkin and apple pies
    (N'2025-11-12T08:00:00', 2, 23, 1),  -- 32: Saffron Masala, restaurant kitchen
    (N'2025-11-14T08:00:00', 2, 9, 1),  -- 33: Princess Luna, castle kitchen
    (N'2025-11-17T08:00:00', 2, 27, 1),  -- 34: Mr. Cake, tart toppings
    (N'2025-11-19T08:00:00', 2, 28, 1),  -- 35: Coriander Cumin, restaurant kitchen
    (N'2025-11-21T08:00:00', 2, 25, 1),  -- 36: Limestone Pie, rock farm family supper
    (N'2025-11-24T08:00:00', 2, 4, 1),  -- 37: Pinkie Pie, pie filling
    (N'2025-11-26T08:00:00', 2, 23, 1),  -- 38: Saffron Masala, restaurant kitchen
    (N'2025-11-28T08:00:00', 2, 29, 1),  -- 39: Cheerilee, class fruit snack
    (N'2025-12-01T08:00:00', 2, 22, 1),  -- 40: Mrs. Cake, pumpkin and apple pies
    (N'2025-12-03T08:00:00', 2, 28, 5),  -- 41: Coriander Cumin, restaurant kitchen
    (N'2025-12-05T08:00:00', 2, 15, 1),  -- 42: Maud Pie, household soup
    (N'2025-12-08T08:00:00', 2, 27, 3),  -- 43: Mr. Cake, tart toppings
    (N'2025-12-10T08:00:00', 2, 23, 4),  -- 44: Saffron Masala, restaurant kitchen
    (N'2025-12-12T08:00:00', 2, 1, 2);  -- 45: Twilight Sparkle, soup for the castle kitchen

INSERT INTO farm.order_items (id_order, id_products, quantity)
VALUES
    (1, 4, 19),  -- Apple Gala
    (1, 6, 7),  -- Pear Conference
    (2, 10, 25),  -- Potato Russet
    (2, 14, 10),  -- Carrot Standard
    (2, 16, 8),  -- Onion Yellow
    (2, 28, 7),  -- Broccoli
    (3, 10, 2),  -- Potato Russet
    (3, 14, 1),  -- Carrot Standard
    (3, 16, 0.5),  -- Onion Yellow
    (4, 40, 10),  -- Pumpkin Regular
    (4, 1, 12),  -- Apple Granny Smith
    (5, 10, 24),  -- Potato Russet
    (5, 23, 11),  -- Tomato Roma
    (5, 29, 9),  -- Cauliflower
    (6, 14, 7),  -- Carrot Standard
    (6, 4, 3),  -- Apple Gala
    (7, 51, 4),  -- Strawberry
    (7, 49, 5),  -- Cherry Bing
    (8, 10, 27),  -- Potato Russet
    (8, 14, 10),  -- Carrot Standard
    (8, 16, 8),  -- Onion Yellow
    (8, 28, 7),  -- Broccoli
    (9, 6, 2),  -- Pear Conference
    (9, 4, 2),  -- Apple Gala
    (10, 4, 19),  -- Apple Gala
    (10, 6, 7),  -- Pear Conference
    (11, 10, 23),  -- Potato Russet
    (11, 23, 11),  -- Tomato Roma
    (11, 29, 9),  -- Cauliflower
    (12, 10, 18),  -- Potato Russet
    (12, 14, 12),  -- Carrot Standard
    (12, 25, 9),  -- Cabbage White
    (13, 40, 10),  -- Pumpkin Regular
    (13, 1, 12),  -- Apple Granny Smith
    (14, 10, 26),  -- Potato Russet
    (14, 14, 10),  -- Carrot Standard
    (14, 16, 8),  -- Onion Yellow
    (14, 28, 7),  -- Broccoli
    (15, 10, 4),  -- Potato Russet
    (15, 16, 1),  -- Onion Yellow
    (15, 25, 2),  -- Cabbage White
    (16, 51, 4),  -- Strawberry
    (16, 49, 5),  -- Cherry Bing
    (17, 10, 25),  -- Potato Russet
    (17, 23, 11),  -- Tomato Roma
    (17, 29, 9),  -- Cauliflower
    (18, 4, 9),  -- Apple Gala
    (18, 6, 3),  -- Pear Conference
    (19, 4, 19),  -- Apple Gala
    (19, 6, 7),  -- Pear Conference
    (20, 10, 25),  -- Potato Russet
    (20, 14, 10),  -- Carrot Standard
    (20, 16, 8),  -- Onion Yellow
    (20, 28, 7),  -- Broccoli
    (21, 10, 2),  -- Potato Russet
    (21, 14, 1),  -- Carrot Standard
    (22, 40, 10),  -- Pumpkin Regular
    (22, 1, 12),  -- Apple Granny Smith
    (23, 10, 24),  -- Potato Russet
    (23, 23, 11),  -- Tomato Roma
    (23, 29, 9),  -- Cauliflower
    (24, 10, 2),  -- Potato Russet
    (24, 14, 1),  -- Carrot Standard
    (24, 16, 0.5),  -- Onion Yellow
    (25, 51, 4),  -- Strawberry
    (25, 49, 5),  -- Cherry Bing
    (26, 10, 27),  -- Potato Russet
    (26, 14, 10),  -- Carrot Standard
    (26, 16, 8),  -- Onion Yellow
    (26, 28, 7),  -- Broccoli
    (27, 14, 8),  -- Carrot Standard
    (27, 4, 3),  -- Apple Gala
    (28, 4, 19),  -- Apple Gala
    (28, 6, 7),  -- Pear Conference
    (29, 10, 23),  -- Potato Russet
    (29, 23, 11),  -- Tomato Roma
    (29, 29, 9),  -- Cauliflower
    (30, 6, 2),  -- Pear Conference
    (30, 4, 2),  -- Apple Gala
    (31, 40, 10),  -- Pumpkin Regular
    (31, 1, 12),  -- Apple Granny Smith
    (32, 10, 26),  -- Potato Russet
    (32, 14, 10),  -- Carrot Standard
    (32, 16, 8),  -- Onion Yellow
    (32, 28, 7),  -- Broccoli
    (33, 10, 19),  -- Potato Russet
    (33, 14, 12),  -- Carrot Standard
    (33, 25, 9),  -- Cabbage White
    (34, 51, 4),  -- Strawberry
    (34, 49, 5),  -- Cherry Bing
    (35, 10, 25),  -- Potato Russet
    (35, 23, 11),  -- Tomato Roma
    (35, 29, 9),  -- Cauliflower
    (36, 10, 4),  -- Potato Russet
    (36, 16, 1),  -- Onion Yellow
    (36, 25, 2),  -- Cabbage White
    (37, 4, 19),  -- Apple Gala
    (37, 6, 7),  -- Pear Conference
    (38, 10, 25),  -- Potato Russet
    (38, 14, 10),  -- Carrot Standard
    (38, 16, 8),  -- Onion Yellow
    (38, 28, 7),  -- Broccoli
    (39, 4, 7),  -- Apple Gala
    (39, 6, 3),  -- Pear Conference
    (40, 40, 10),  -- Pumpkin Regular
    (40, 1, 12),  -- Apple Granny Smith
    (41, 10, 24),  -- Potato Russet
    (41, 23, 11),  -- Tomato Roma
    (41, 29, 9),  -- Cauliflower
    (42, 10, 2),  -- Potato Russet
    (42, 14, 1),  -- Carrot Standard
    (43, 4, 60),  -- Apple Gala
    (43, 6, 12),  -- Pear Conference
    (44, 10, 27),  -- Potato Russet
    (44, 14, 10),  -- Carrot Standard
    (44, 16, 8),  -- Onion Yellow
    (44, 28, 7),  -- Broccoli
    (45, 10, 2),  -- Potato Russet
    (45, 14, 1),  -- Carrot Standard
    (45, 16, 0.5);  -- Onion Yellow

INSERT INTO farm.delivery (planning_delivery_date, fact_delivery_date, id_order, id_employee_delivery, id_delivery_location, id_delivery_status)
VALUES
    (N'2025-09-02T11:00:00', N'2025-09-02T11:00:00', 1, 13, 4, 1),  -- 1: Pinkie Pie, order 1
    (N'2025-09-04T11:00:00', N'2025-09-04T11:00:00', 2, 13, 28, 1),  -- 2: Saffron Masala, order 2
    (N'2025-09-05T11:00:00', N'2025-09-05T11:00:00', 2, 13, 28, 1),  -- 3: Saffron Masala, order 2
    (N'2025-09-06T11:00:00', N'2025-09-06T11:00:00', 3, 13, 22, 1),  -- 4: Twilight Sparkle, order 3
    (N'2025-09-09T11:00:00', N'2025-09-09T11:00:00', 4, 13, 4, 1),  -- 5: Mrs. Cake, order 4
    (N'2025-09-11T11:00:00', N'2025-09-11T11:00:00', 5, 13, 28, 1),  -- 6: Coriander Cumin, order 5
    (N'2025-09-12T11:00:00', N'2025-09-12T11:00:00', 5, 13, 28, 1),  -- 7: Coriander Cumin, order 5
    (N'2025-09-13T11:00:00', N'2025-09-13T11:00:00', 6, 13, 5, 1),  -- 8: Fluttershy, order 6
    (N'2025-09-16T11:00:00', N'2025-09-16T11:00:00', 7, 13, 4, 1),  -- 9: Mr. Cake, order 7
    (N'2025-09-18T11:00:00', N'2025-09-18T11:00:00', 8, 13, 28, 1),  -- 10: Saffron Masala, order 8
    (N'2025-09-19T11:00:00', N'2025-09-19T11:00:00', 8, 13, 28, 1),  -- 11: Saffron Masala, order 8
    (N'2025-09-20T11:00:00', N'2025-09-20T11:00:00', 9, 13, 3, 1),  -- 12: Rarity, order 9
    (N'2025-09-23T11:00:00', N'2025-09-23T11:00:00', 10, 13, 4, 1),  -- 13: Pinkie Pie, order 10
    (N'2025-09-25T11:00:00', N'2025-09-25T11:00:00', 11, 13, 28, 1),  -- 14: Coriander Cumin, order 11
    (N'2025-09-26T11:00:00', N'2025-09-26T11:00:00', 11, 13, 28, 1),  -- 15: Coriander Cumin, order 11
    (N'2025-09-27T11:00:00', N'2025-09-27T11:00:00', 12, 13, 7, 1),  -- 16: Princess Luna, order 12
    (N'2025-09-30T11:00:00', N'2025-09-30T11:00:00', 13, 13, 4, 1),  -- 17: Mrs. Cake, order 13
    (N'2025-10-02T11:00:00', N'2025-10-02T11:00:00', 14, 13, 28, 1),  -- 18: Saffron Masala, order 14
    (N'2025-10-03T11:00:00', N'2025-10-03T11:00:00', 14, 13, 28, 1),  -- 19: Saffron Masala, order 14
    (N'2025-10-04T11:00:00', N'2025-10-04T11:00:00', 15, 13, 6, 1),  -- 20: Limestone Pie, order 15
    (N'2025-10-07T11:00:00', N'2025-10-07T11:00:00', 16, 13, 4, 1),  -- 21: Mr. Cake, order 16
    (N'2025-10-09T11:00:00', N'2025-10-09T11:00:00', 17, 13, 28, 1),  -- 22: Coriander Cumin, order 17
    (N'2025-10-10T11:00:00', N'2025-10-10T11:00:00', 17, 13, 28, 1),  -- 23: Coriander Cumin, order 17
    (N'2025-10-11T11:00:00', N'2025-10-11T11:00:00', 18, 13, 24, 1),  -- 24: Cheerilee, order 18
    (N'2025-10-14T11:00:00', N'2025-10-14T11:00:00', 19, 13, 4, 1),  -- 25: Pinkie Pie, order 19
    (N'2025-10-16T11:00:00', N'2025-10-16T11:00:00', 20, 13, 28, 1),  -- 26: Saffron Masala, order 20
    (N'2025-10-17T11:00:00', N'2025-10-17T11:00:00', 20, 13, 28, 1),  -- 27: Saffron Masala, order 20
    (N'2025-10-18T11:00:00', N'2025-10-18T11:00:00', 21, 13, 31, 1),  -- 28: Maud Pie, order 21
    (N'2025-10-21T11:00:00', N'2025-10-21T11:00:00', 22, 13, 4, 1),  -- 29: Mrs. Cake, order 22
    (N'2025-10-23T11:00:00', N'2025-10-23T11:00:00', 23, 13, 28, 1),  -- 30: Coriander Cumin, order 23
    (N'2025-10-24T11:00:00', N'2025-10-24T11:00:00', 23, 13, 28, 1),  -- 31: Coriander Cumin, order 23
    (N'2025-10-25T11:00:00', N'2025-10-25T11:00:00', 24, 13, 22, 1),  -- 32: Twilight Sparkle, order 24
    (N'2025-10-28T11:00:00', N'2025-10-28T11:00:00', 25, 13, 4, 1),  -- 33: Mr. Cake, order 25
    (N'2025-10-30T11:00:00', N'2025-10-30T11:00:00', 26, 13, 28, 1),  -- 34: Saffron Masala, order 26
    (N'2025-10-31T11:00:00', N'2025-10-31T11:00:00', 26, 13, 28, 1),  -- 35: Saffron Masala, order 26
    (N'2025-11-01T11:00:00', N'2025-11-01T11:00:00', 27, 13, 5, 1),  -- 36: Fluttershy, order 27
    (N'2025-11-04T11:00:00', N'2025-11-04T11:00:00', 28, 13, 4, 1),  -- 37: Pinkie Pie, order 28
    (N'2025-11-06T11:00:00', N'2025-11-06T11:00:00', 29, 13, 28, 1),  -- 38: Coriander Cumin, order 29
    (N'2025-11-07T11:00:00', N'2025-11-07T11:00:00', 29, 13, 28, 1),  -- 39: Coriander Cumin, order 29
    (N'2025-11-08T11:00:00', N'2025-11-08T11:00:00', 30, 13, 3, 1),  -- 40: Rarity, order 30
    (N'2025-11-11T11:00:00', N'2025-11-11T11:00:00', 31, 13, 4, 1),  -- 41: Mrs. Cake, order 31
    (N'2025-11-13T11:00:00', N'2025-11-13T11:00:00', 32, 13, 28, 1),  -- 42: Saffron Masala, order 32
    (N'2025-11-14T11:00:00', N'2025-11-14T11:00:00', 32, 13, 28, 1),  -- 43: Saffron Masala, order 32
    (N'2025-11-15T11:00:00', N'2025-11-15T11:00:00', 33, 13, 7, 1),  -- 44: Princess Luna, order 33
    (N'2025-11-18T11:00:00', N'2025-11-18T11:00:00', 34, 13, 4, 1),  -- 45: Mr. Cake, order 34
    (N'2025-11-20T11:00:00', N'2025-11-20T11:00:00', 35, 13, 28, 1),  -- 46: Coriander Cumin, order 35
    (N'2025-11-21T11:00:00', N'2025-11-21T11:00:00', 35, 13, 28, 1),  -- 47: Coriander Cumin, order 35
    (N'2025-11-22T11:00:00', N'2025-11-22T11:00:00', 36, 13, 6, 1),  -- 48: Limestone Pie, order 36
    (N'2025-11-25T11:00:00', N'2025-11-25T11:00:00', 37, 13, 4, 1),  -- 49: Pinkie Pie, order 37
    (N'2025-11-27T11:00:00', N'2025-11-27T11:00:00', 38, 13, 28, 1),  -- 50: Saffron Masala, order 38
    (N'2025-11-28T11:00:00', N'2025-11-28T11:00:00', 38, 13, 28, 1),  -- 51: Saffron Masala, order 38
    (N'2025-11-29T11:00:00', N'2025-11-29T11:00:00', 39, 13, 24, 1),  -- 52: Cheerilee, order 39
    (N'2025-12-02T11:00:00', N'2025-12-02T11:00:00', 40, 13, 4, 1),  -- 53: Mrs. Cake, order 40
    (N'2025-12-04T11:00:00', NULL, 41, 13, 28, 4),  -- 54: Coriander Cumin, order 41
    (N'2025-12-05T11:00:00', NULL, 41, 13, 28, 4),  -- 55: Coriander Cumin, order 41
    (N'2025-12-06T11:00:00', N'2025-12-06T11:00:00', 42, 13, 31, 1),  -- 56: Maud Pie, order 42
    (N'2025-12-09T11:00:00', N'2025-12-09T11:00:00', 43, 13, 4, 1),  -- 57: Mr. Cake, order 43
    (N'2025-12-16T11:00:00', NULL, 43, 13, 4, 2),  -- 58: Mr. Cake, order 43
    (N'2025-12-12T11:00:00', NULL, 44, 13, 28, 3),  -- 59: Saffron Masala, order 44
    (N'2025-12-16T11:00:00', NULL, 44, 13, 28, 2);  -- 60: Saffron Masala, order 44

INSERT INTO farm.delivery_items (id_order, id_delivery, id_products, quantity)
VALUES
    (1, 1, 4, 19),  -- Apple Gala
    (1, 1, 6, 7),  -- Pear Conference
    (2, 2, 10, 25),  -- Potato Russet
    (2, 2, 14, 10),  -- Carrot Standard
    (2, 2, 16, 5),  -- Onion Yellow
    (2, 3, 16, 3),  -- Onion Yellow
    (2, 3, 28, 7),  -- Broccoli
    (3, 4, 10, 2),  -- Potato Russet
    (3, 4, 14, 1),  -- Carrot Standard
    (3, 4, 16, 0.5),  -- Onion Yellow
    (4, 5, 40, 10),  -- Pumpkin Regular
    (4, 5, 1, 12),  -- Apple Granny Smith
    (5, 6, 10, 24),  -- Potato Russet
    (5, 6, 23, 11),  -- Tomato Roma
    (5, 6, 29, 5),  -- Cauliflower
    (5, 7, 29, 4),  -- Cauliflower
    (6, 8, 14, 7),  -- Carrot Standard
    (6, 8, 4, 3),  -- Apple Gala
    (7, 9, 51, 4),  -- Strawberry
    (7, 9, 49, 5),  -- Cherry Bing
    (8, 10, 10, 27),  -- Potato Russet
    (8, 10, 14, 10),  -- Carrot Standard
    (8, 10, 16, 3),  -- Onion Yellow
    (8, 11, 16, 5),  -- Onion Yellow
    (8, 11, 28, 7),  -- Broccoli
    (9, 12, 6, 2),  -- Pear Conference
    (9, 12, 4, 2),  -- Apple Gala
    (10, 13, 4, 19),  -- Apple Gala
    (10, 13, 6, 7),  -- Pear Conference
    (11, 14, 10, 23),  -- Potato Russet
    (11, 14, 23, 11),  -- Tomato Roma
    (11, 14, 29, 6),  -- Cauliflower
    (11, 15, 29, 3),  -- Cauliflower
    (12, 16, 10, 18),  -- Potato Russet
    (12, 16, 14, 12),  -- Carrot Standard
    (12, 16, 25, 9),  -- Cabbage White
    (13, 17, 40, 10),  -- Pumpkin Regular
    (13, 17, 1, 12),  -- Apple Granny Smith
    (14, 18, 10, 26),  -- Potato Russet
    (14, 18, 14, 10),  -- Carrot Standard
    (14, 18, 16, 4),  -- Onion Yellow
    (14, 19, 16, 4),  -- Onion Yellow
    (14, 19, 28, 7),  -- Broccoli
    (15, 20, 10, 4),  -- Potato Russet
    (15, 20, 16, 1),  -- Onion Yellow
    (15, 20, 25, 2),  -- Cabbage White
    (16, 21, 51, 4),  -- Strawberry
    (16, 21, 49, 5),  -- Cherry Bing
    (17, 22, 10, 25),  -- Potato Russet
    (17, 22, 23, 11),  -- Tomato Roma
    (17, 22, 29, 4),  -- Cauliflower
    (17, 23, 29, 5),  -- Cauliflower
    (18, 24, 4, 9),  -- Apple Gala
    (18, 24, 6, 3),  -- Pear Conference
    (19, 25, 4, 19),  -- Apple Gala
    (19, 25, 6, 7),  -- Pear Conference
    (20, 26, 10, 25),  -- Potato Russet
    (20, 26, 14, 10),  -- Carrot Standard
    (20, 26, 16, 5),  -- Onion Yellow
    (20, 27, 16, 3),  -- Onion Yellow
    (20, 27, 28, 7),  -- Broccoli
    (21, 28, 10, 2),  -- Potato Russet
    (21, 28, 14, 1),  -- Carrot Standard
    (22, 29, 40, 10),  -- Pumpkin Regular
    (22, 29, 1, 12),  -- Apple Granny Smith
    (23, 30, 10, 24),  -- Potato Russet
    (23, 30, 23, 11),  -- Tomato Roma
    (23, 30, 29, 5),  -- Cauliflower
    (23, 31, 29, 4),  -- Cauliflower
    (24, 32, 10, 2),  -- Potato Russet
    (24, 32, 14, 1),  -- Carrot Standard
    (24, 32, 16, 0.5),  -- Onion Yellow
    (25, 33, 51, 4),  -- Strawberry
    (25, 33, 49, 5),  -- Cherry Bing
    (26, 34, 10, 27),  -- Potato Russet
    (26, 34, 14, 10),  -- Carrot Standard
    (26, 34, 16, 3),  -- Onion Yellow
    (26, 35, 16, 5),  -- Onion Yellow
    (26, 35, 28, 7),  -- Broccoli
    (27, 36, 14, 8),  -- Carrot Standard
    (27, 36, 4, 3),  -- Apple Gala
    (28, 37, 4, 19),  -- Apple Gala
    (28, 37, 6, 7),  -- Pear Conference
    (29, 38, 10, 23),  -- Potato Russet
    (29, 38, 23, 11),  -- Tomato Roma
    (29, 38, 29, 6),  -- Cauliflower
    (29, 39, 29, 3),  -- Cauliflower
    (30, 40, 6, 2),  -- Pear Conference
    (30, 40, 4, 2),  -- Apple Gala
    (31, 41, 40, 10),  -- Pumpkin Regular
    (31, 41, 1, 12),  -- Apple Granny Smith
    (32, 42, 10, 26),  -- Potato Russet
    (32, 42, 14, 10),  -- Carrot Standard
    (32, 42, 16, 4),  -- Onion Yellow
    (32, 43, 16, 4),  -- Onion Yellow
    (32, 43, 28, 7),  -- Broccoli
    (33, 44, 10, 19),  -- Potato Russet
    (33, 44, 14, 12),  -- Carrot Standard
    (33, 44, 25, 9),  -- Cabbage White
    (34, 45, 51, 4),  -- Strawberry
    (34, 45, 49, 5),  -- Cherry Bing
    (35, 46, 10, 25),  -- Potato Russet
    (35, 46, 23, 11),  -- Tomato Roma
    (35, 46, 29, 4),  -- Cauliflower
    (35, 47, 29, 5),  -- Cauliflower
    (36, 48, 10, 4),  -- Potato Russet
    (36, 48, 16, 1),  -- Onion Yellow
    (36, 48, 25, 2),  -- Cabbage White
    (37, 49, 4, 19),  -- Apple Gala
    (37, 49, 6, 7),  -- Pear Conference
    (38, 50, 10, 25),  -- Potato Russet
    (38, 50, 14, 10),  -- Carrot Standard
    (38, 50, 16, 5),  -- Onion Yellow
    (38, 51, 16, 3),  -- Onion Yellow
    (38, 51, 28, 7),  -- Broccoli
    (39, 52, 4, 7),  -- Apple Gala
    (39, 52, 6, 3),  -- Pear Conference
    (40, 53, 40, 10),  -- Pumpkin Regular
    (40, 53, 1, 12),  -- Apple Granny Smith
    (41, 54, 10, 24),  -- Potato Russet
    (41, 54, 23, 11),  -- Tomato Roma
    (41, 54, 29, 5),  -- Cauliflower
    (41, 55, 29, 4),  -- Cauliflower
    (42, 56, 10, 2),  -- Potato Russet
    (42, 56, 14, 1),  -- Carrot Standard
    (43, 57, 4, 40),  -- Apple Gala
    (43, 58, 4, 20),  -- Apple Gala
    (43, 58, 6, 12),  -- Pear Conference
    (44, 59, 10, 27),  -- Potato Russet
    (44, 59, 14, 10),  -- Carrot Standard
    (44, 59, 16, 3),  -- Onion Yellow
    (44, 60, 16, 5),  -- Onion Yellow
    (44, 60, 28, 7);  -- Broccoli

INSERT INTO farm.stock_movements (date_move, id_products, quantity, id_employee, storage_place_id, id_movement_type, id_counterparty_location, id_order, movement_note)
VALUES
    (N'2025-09-01T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-09-01T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-09-01T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-09-02T06:00:00', 4, 19, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-02T06:00:00', 6, 7, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-02T07:00:00', 4, 19, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 1'),
    (N'2025-09-02T07:00:00', 6, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 1'),
    (N'2025-09-02T08:00:00', 4, 19, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 1'),
    (N'2025-09-02T08:00:00', 6, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 1'),
    (N'2025-09-02T09:00:00', 4, 19, 13, 2, 2, 4, 1, N'Trip 1: pie filling'),
    (N'2025-09-02T09:00:00', 6, 7, 13, 2, 2, 4, 1, N'Trip 1: pie filling'),
    (N'2025-09-04T06:00:00', 10, 25, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-04T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-09-04T06:00:00', 16, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-04T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 2'),
    (N'2025-09-04T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 2'),
    (N'2025-09-04T09:00:00', 10, 25, 13, 1, 2, 28, 2, N'Trip 2: restaurant kitchen'),
    (N'2025-09-04T09:00:00', 14, 10, 13, 2, 2, 28, 2, N'Trip 2: restaurant kitchen'),
    (N'2025-09-04T09:00:00', 16, 5, 13, 1, 2, 28, 2, N'Trip 2: restaurant kitchen'),
    (N'2025-09-05T06:00:00', 16, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-05T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-05T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 3'),
    (N'2025-09-05T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 3'),
    (N'2025-09-05T09:00:00', 16, 3, 13, 1, 2, 28, 2, N'Trip 3: restaurant kitchen'),
    (N'2025-09-05T09:00:00', 28, 7, 13, 2, 2, 28, 2, N'Trip 3: restaurant kitchen'),
    (N'2025-09-06T06:00:00', 10, 2, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-06T06:00:00', 14, 1, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-09-06T06:00:00', 16, 0.5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-06T07:00:00', 14, 1, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 4'),
    (N'2025-09-06T08:00:00', 14, 1, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 4'),
    (N'2025-09-06T09:00:00', 10, 2, 13, 1, 2, 22, 3, N'Trip 4: soup for the castle kitchen'),
    (N'2025-09-06T09:00:00', 14, 1, 13, 2, 2, 22, 3, N'Trip 4: soup for the castle kitchen'),
    (N'2025-09-06T09:00:00', 16, 0.5, 13, 1, 2, 22, 3, N'Trip 4: soup for the castle kitchen'),
    (N'2025-09-08T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-09-08T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-09-08T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-09-09T06:00:00', 40, 10, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-09T06:00:00', 1, 12, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-09T07:00:00', 1, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 5'),
    (N'2025-09-09T08:00:00', 1, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 5'),
    (N'2025-09-09T09:00:00', 40, 10, 13, 1, 2, 4, 4, N'Trip 5: pumpkin and apple pies'),
    (N'2025-09-09T09:00:00', 1, 12, 13, 2, 2, 4, 4, N'Trip 5: pumpkin and apple pies'),
    (N'2025-09-11T06:00:00', 10, 24, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-11T06:00:00', 23, 11, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-11T06:00:00', 29, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-11T07:00:00', 29, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 6'),
    (N'2025-09-11T08:00:00', 29, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 6'),
    (N'2025-09-11T09:00:00', 10, 24, 13, 1, 2, 28, 5, N'Trip 6: restaurant kitchen'),
    (N'2025-09-11T09:00:00', 23, 11, 13, 1, 2, 28, 5, N'Trip 6: restaurant kitchen'),
    (N'2025-09-11T09:00:00', 29, 5, 13, 2, 2, 28, 5, N'Trip 6: restaurant kitchen'),
    (N'2025-09-12T06:00:00', 29, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-12T07:00:00', 29, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 7'),
    (N'2025-09-12T08:00:00', 29, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 7'),
    (N'2025-09-12T09:00:00', 29, 4, 13, 2, 2, 28, 5, N'Trip 7: restaurant kitchen'),
    (N'2025-09-13T06:00:00', 14, 7, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-09-13T06:00:00', 4, 3, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-13T07:00:00', 14, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 8'),
    (N'2025-09-13T07:00:00', 4, 3, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 8'),
    (N'2025-09-13T08:00:00', 14, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 8'),
    (N'2025-09-13T08:00:00', 4, 3, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 8'),
    (N'2025-09-13T09:00:00', 14, 7, 13, 2, 2, 5, 6, N'Trip 8: cottage pantry'),
    (N'2025-09-13T09:00:00', 4, 3, 13, 2, 2, 5, 6, N'Trip 8: cottage pantry'),
    (N'2025-09-15T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-09-15T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-09-15T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-09-16T06:00:00', 51, 4, 13, 1, 1, 19, NULL, N'Supplier receipt'),
    (N'2025-09-16T06:00:00', 49, 5, 13, 1, 1, 14, NULL, N'Supplier receipt'),
    (N'2025-09-16T07:00:00', 51, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 9'),
    (N'2025-09-16T07:00:00', 49, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 9'),
    (N'2025-09-16T08:00:00', 51, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 9'),
    (N'2025-09-16T08:00:00', 49, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 9'),
    (N'2025-09-16T09:00:00', 51, 4, 13, 2, 2, 4, 7, N'Trip 9: tart toppings'),
    (N'2025-09-16T09:00:00', 49, 5, 13, 2, 2, 4, 7, N'Trip 9: tart toppings'),
    (N'2025-09-18T06:00:00', 10, 27, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-18T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-09-18T06:00:00', 16, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-18T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 10'),
    (N'2025-09-18T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 10'),
    (N'2025-09-18T09:00:00', 10, 27, 13, 1, 2, 28, 8, N'Trip 10: restaurant kitchen'),
    (N'2025-09-18T09:00:00', 14, 10, 13, 2, 2, 28, 8, N'Trip 10: restaurant kitchen'),
    (N'2025-09-18T09:00:00', 16, 3, 13, 1, 2, 28, 8, N'Trip 10: restaurant kitchen'),
    (N'2025-09-19T06:00:00', 16, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-19T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-19T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 11'),
    (N'2025-09-19T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 11'),
    (N'2025-09-19T09:00:00', 16, 5, 13, 1, 2, 28, 8, N'Trip 11: restaurant kitchen'),
    (N'2025-09-19T09:00:00', 28, 7, 13, 2, 2, 28, 8, N'Trip 11: restaurant kitchen'),
    (N'2025-09-20T06:00:00', 6, 2, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-20T06:00:00', 4, 2, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-20T07:00:00', 6, 2, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 12'),
    (N'2025-09-20T07:00:00', 4, 2, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 12'),
    (N'2025-09-20T08:00:00', 6, 2, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 12'),
    (N'2025-09-20T08:00:00', 4, 2, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 12'),
    (N'2025-09-20T09:00:00', 6, 2, 13, 2, 2, 3, 9, N'Trip 12: household groceries'),
    (N'2025-09-20T09:00:00', 4, 2, 13, 2, 2, 3, 9, N'Trip 12: household groceries'),
    (N'2025-09-22T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-09-22T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-09-22T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-09-23T06:00:00', 4, 19, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-23T06:00:00', 6, 7, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-23T07:00:00', 4, 19, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 13'),
    (N'2025-09-23T07:00:00', 6, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 13'),
    (N'2025-09-23T08:00:00', 4, 19, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 13'),
    (N'2025-09-23T08:00:00', 6, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 13'),
    (N'2025-09-23T09:00:00', 4, 19, 13, 2, 2, 4, 10, N'Trip 13: pie filling'),
    (N'2025-09-23T09:00:00', 6, 7, 13, 2, 2, 4, 10, N'Trip 13: pie filling'),
    (N'2025-09-25T06:00:00', 10, 23, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-25T06:00:00', 23, 11, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-25T06:00:00', 29, 6, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-25T07:00:00', 29, 6, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 14'),
    (N'2025-09-25T08:00:00', 29, 6, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 14'),
    (N'2025-09-25T09:00:00', 10, 23, 13, 1, 2, 28, 11, N'Trip 14: restaurant kitchen'),
    (N'2025-09-25T09:00:00', 23, 11, 13, 1, 2, 28, 11, N'Trip 14: restaurant kitchen'),
    (N'2025-09-25T09:00:00', 29, 6, 13, 2, 2, 28, 11, N'Trip 14: restaurant kitchen'),
    (N'2025-09-26T06:00:00', 29, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-09-26T07:00:00', 29, 3, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 15'),
    (N'2025-09-26T08:00:00', 29, 3, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 15'),
    (N'2025-09-26T09:00:00', 29, 3, 13, 2, 2, 28, 11, N'Trip 15: restaurant kitchen'),
    (N'2025-09-27T06:00:00', 10, 18, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-27T06:00:00', 14, 12, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-09-27T06:00:00', 25, 9, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-09-27T07:00:00', 14, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 16'),
    (N'2025-09-27T08:00:00', 14, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 16'),
    (N'2025-09-27T09:00:00', 10, 18, 13, 1, 2, 7, 12, N'Trip 16: castle kitchen'),
    (N'2025-09-27T09:00:00', 14, 12, 13, 2, 2, 7, 12, N'Trip 16: castle kitchen'),
    (N'2025-09-27T09:00:00', 25, 9, 13, 1, 2, 7, 12, N'Trip 16: castle kitchen'),
    (N'2025-09-29T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-09-29T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-09-29T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-09-30T06:00:00', 40, 10, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-30T06:00:00', 1, 12, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-09-30T07:00:00', 1, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 17'),
    (N'2025-09-30T08:00:00', 1, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 17'),
    (N'2025-09-30T09:00:00', 40, 10, 13, 1, 2, 4, 13, N'Trip 17: pumpkin and apple pies'),
    (N'2025-09-30T09:00:00', 1, 12, 13, 2, 2, 4, 13, N'Trip 17: pumpkin and apple pies'),
    (N'2025-10-02T06:00:00', 10, 26, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-02T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-10-02T06:00:00', 16, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-02T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 18'),
    (N'2025-10-02T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 18'),
    (N'2025-10-02T09:00:00', 10, 26, 13, 1, 2, 28, 14, N'Trip 18: restaurant kitchen'),
    (N'2025-10-02T09:00:00', 14, 10, 13, 2, 2, 28, 14, N'Trip 18: restaurant kitchen'),
    (N'2025-10-02T09:00:00', 16, 4, 13, 1, 2, 28, 14, N'Trip 18: restaurant kitchen'),
    (N'2025-10-03T06:00:00', 16, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-03T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-03T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 19'),
    (N'2025-10-03T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 19'),
    (N'2025-10-03T09:00:00', 16, 4, 13, 1, 2, 28, 14, N'Trip 19: restaurant kitchen'),
    (N'2025-10-03T09:00:00', 28, 7, 13, 2, 2, 28, 14, N'Trip 19: restaurant kitchen'),
    (N'2025-10-04T06:00:00', 10, 4, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-04T06:00:00', 16, 1, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-04T06:00:00', 25, 2, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-04T09:00:00', 10, 4, 13, 1, 2, 6, 15, N'Trip 20: rock farm family supper'),
    (N'2025-10-04T09:00:00', 16, 1, 13, 1, 2, 6, 15, N'Trip 20: rock farm family supper'),
    (N'2025-10-04T09:00:00', 25, 2, 13, 1, 2, 6, 15, N'Trip 20: rock farm family supper'),
    (N'2025-10-06T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-10-06T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-10-06T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-10-07T06:00:00', 51, 4, 13, 1, 1, 19, NULL, N'Supplier receipt'),
    (N'2025-10-07T06:00:00', 49, 5, 13, 1, 1, 14, NULL, N'Supplier receipt'),
    (N'2025-10-07T07:00:00', 51, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 21'),
    (N'2025-10-07T07:00:00', 49, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 21'),
    (N'2025-10-07T08:00:00', 51, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 21'),
    (N'2025-10-07T08:00:00', 49, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 21'),
    (N'2025-10-07T09:00:00', 51, 4, 13, 2, 2, 4, 16, N'Trip 21: tart toppings'),
    (N'2025-10-07T09:00:00', 49, 5, 13, 2, 2, 4, 16, N'Trip 21: tart toppings'),
    (N'2025-10-09T06:00:00', 10, 25, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-09T06:00:00', 23, 11, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-09T06:00:00', 29, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-09T07:00:00', 29, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 22'),
    (N'2025-10-09T08:00:00', 29, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 22'),
    (N'2025-10-09T09:00:00', 10, 25, 13, 1, 2, 28, 17, N'Trip 22: restaurant kitchen'),
    (N'2025-10-09T09:00:00', 23, 11, 13, 1, 2, 28, 17, N'Trip 22: restaurant kitchen'),
    (N'2025-10-09T09:00:00', 29, 4, 13, 2, 2, 28, 17, N'Trip 22: restaurant kitchen'),
    (N'2025-10-10T06:00:00', 29, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-10T07:00:00', 29, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 23'),
    (N'2025-10-10T08:00:00', 29, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 23'),
    (N'2025-10-10T09:00:00', 29, 5, 13, 2, 2, 28, 17, N'Trip 23: restaurant kitchen'),
    (N'2025-10-11T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-10-11T06:00:00', 6, 3, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-10-11T07:00:00', 4, 9, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 24'),
    (N'2025-10-11T07:00:00', 6, 3, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 24'),
    (N'2025-10-11T08:00:00', 4, 9, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 24'),
    (N'2025-10-11T08:00:00', 6, 3, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 24'),
    (N'2025-10-11T09:00:00', 4, 9, 13, 2, 2, 24, 18, N'Trip 24: class fruit snack'),
    (N'2025-10-11T09:00:00', 6, 3, 13, 2, 2, 24, 18, N'Trip 24: class fruit snack'),
    (N'2025-10-13T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-10-13T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-10-13T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-10-14T06:00:00', 4, 19, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-10-14T06:00:00', 6, 7, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-10-14T07:00:00', 4, 19, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 25'),
    (N'2025-10-14T07:00:00', 6, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 25'),
    (N'2025-10-14T08:00:00', 4, 19, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 25'),
    (N'2025-10-14T08:00:00', 6, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 25'),
    (N'2025-10-14T09:00:00', 4, 19, 13, 2, 2, 4, 19, N'Trip 25: pie filling'),
    (N'2025-10-14T09:00:00', 6, 7, 13, 2, 2, 4, 19, N'Trip 25: pie filling'),
    (N'2025-10-16T06:00:00', 10, 25, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-16T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-10-16T06:00:00', 16, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-16T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 26'),
    (N'2025-10-16T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 26'),
    (N'2025-10-16T09:00:00', 10, 25, 13, 1, 2, 28, 20, N'Trip 26: restaurant kitchen'),
    (N'2025-10-16T09:00:00', 14, 10, 13, 2, 2, 28, 20, N'Trip 26: restaurant kitchen'),
    (N'2025-10-16T09:00:00', 16, 5, 13, 1, 2, 28, 20, N'Trip 26: restaurant kitchen'),
    (N'2025-10-17T06:00:00', 16, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-17T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-17T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 27'),
    (N'2025-10-17T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 27'),
    (N'2025-10-17T09:00:00', 16, 3, 13, 1, 2, 28, 20, N'Trip 27: restaurant kitchen'),
    (N'2025-10-17T09:00:00', 28, 7, 13, 2, 2, 28, 20, N'Trip 27: restaurant kitchen'),
    (N'2025-10-18T06:00:00', 10, 2, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-18T06:00:00', 14, 1, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-10-18T07:00:00', 14, 1, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 28'),
    (N'2025-10-18T08:00:00', 14, 1, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 28'),
    (N'2025-10-18T09:00:00', 10, 2, 13, 1, 2, 31, 21, N'Trip 28: household soup'),
    (N'2025-10-18T09:00:00', 14, 1, 13, 2, 2, 31, 21, N'Trip 28: household soup'),
    (N'2025-10-20T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-10-20T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-10-20T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-10-21T06:00:00', 40, 10, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-10-21T06:00:00', 1, 12, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-10-21T07:00:00', 1, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 29'),
    (N'2025-10-21T08:00:00', 1, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 29'),
    (N'2025-10-21T09:00:00', 40, 10, 13, 1, 2, 4, 22, N'Trip 29: pumpkin and apple pies'),
    (N'2025-10-21T09:00:00', 1, 12, 13, 2, 2, 4, 22, N'Trip 29: pumpkin and apple pies'),
    (N'2025-10-23T06:00:00', 10, 24, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-23T06:00:00', 23, 11, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-23T06:00:00', 29, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-23T07:00:00', 29, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 30'),
    (N'2025-10-23T08:00:00', 29, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 30'),
    (N'2025-10-23T09:00:00', 10, 24, 13, 1, 2, 28, 23, N'Trip 30: restaurant kitchen'),
    (N'2025-10-23T09:00:00', 23, 11, 13, 1, 2, 28, 23, N'Trip 30: restaurant kitchen'),
    (N'2025-10-23T09:00:00', 29, 5, 13, 2, 2, 28, 23, N'Trip 30: restaurant kitchen'),
    (N'2025-10-24T06:00:00', 29, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-24T07:00:00', 29, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 31'),
    (N'2025-10-24T08:00:00', 29, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 31'),
    (N'2025-10-24T09:00:00', 29, 4, 13, 2, 2, 28, 23, N'Trip 31: restaurant kitchen'),
    (N'2025-10-25T06:00:00', 10, 2, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-25T06:00:00', 14, 1, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-10-25T06:00:00', 16, 0.5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-25T07:00:00', 14, 1, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 32'),
    (N'2025-10-25T08:00:00', 14, 1, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 32'),
    (N'2025-10-25T09:00:00', 10, 2, 13, 1, 2, 22, 24, N'Trip 32: soup for the castle kitchen'),
    (N'2025-10-25T09:00:00', 14, 1, 13, 2, 2, 22, 24, N'Trip 32: soup for the castle kitchen'),
    (N'2025-10-25T09:00:00', 16, 0.5, 13, 1, 2, 22, 24, N'Trip 32: soup for the castle kitchen'),
    (N'2025-10-27T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-10-27T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-10-27T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-10-28T06:00:00', 51, 4, 13, 1, 1, 19, NULL, N'Supplier receipt'),
    (N'2025-10-28T06:00:00', 49, 5, 13, 1, 1, 14, NULL, N'Supplier receipt'),
    (N'2025-10-28T07:00:00', 51, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 33'),
    (N'2025-10-28T07:00:00', 49, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 33'),
    (N'2025-10-28T08:00:00', 51, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 33'),
    (N'2025-10-28T08:00:00', 49, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 33'),
    (N'2025-10-28T09:00:00', 51, 4, 13, 2, 2, 4, 25, N'Trip 33: tart toppings'),
    (N'2025-10-28T09:00:00', 49, 5, 13, 2, 2, 4, 25, N'Trip 33: tart toppings'),
    (N'2025-10-30T06:00:00', 10, 27, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-10-30T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-10-30T06:00:00', 16, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-30T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 34'),
    (N'2025-10-30T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 34'),
    (N'2025-10-30T09:00:00', 10, 27, 13, 1, 2, 28, 26, N'Trip 34: restaurant kitchen'),
    (N'2025-10-30T09:00:00', 14, 10, 13, 2, 2, 28, 26, N'Trip 34: restaurant kitchen'),
    (N'2025-10-30T09:00:00', 16, 3, 13, 1, 2, 28, 26, N'Trip 34: restaurant kitchen'),
    (N'2025-10-31T06:00:00', 16, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-31T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-10-31T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 35'),
    (N'2025-10-31T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 35'),
    (N'2025-10-31T09:00:00', 16, 5, 13, 1, 2, 28, 26, N'Trip 35: restaurant kitchen'),
    (N'2025-10-31T09:00:00', 28, 7, 13, 2, 2, 28, 26, N'Trip 35: restaurant kitchen'),
    (N'2025-11-01T06:00:00', 14, 8, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-11-01T06:00:00', 4, 3, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-01T07:00:00', 14, 8, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 36'),
    (N'2025-11-01T07:00:00', 4, 3, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 36'),
    (N'2025-11-01T08:00:00', 14, 8, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 36'),
    (N'2025-11-01T08:00:00', 4, 3, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 36'),
    (N'2025-11-01T09:00:00', 14, 8, 13, 2, 2, 5, 27, N'Trip 36: cottage pantry'),
    (N'2025-11-01T09:00:00', 4, 3, 13, 2, 2, 5, 27, N'Trip 36: cottage pantry'),
    (N'2025-11-03T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-11-03T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-11-03T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-11-04T06:00:00', 4, 19, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-04T06:00:00', 6, 7, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-04T07:00:00', 4, 19, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 37'),
    (N'2025-11-04T07:00:00', 6, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 37'),
    (N'2025-11-04T08:00:00', 4, 19, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 37'),
    (N'2025-11-04T08:00:00', 6, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 37'),
    (N'2025-11-04T09:00:00', 4, 19, 13, 2, 2, 4, 28, N'Trip 37: pie filling'),
    (N'2025-11-04T09:00:00', 6, 7, 13, 2, 2, 4, 28, N'Trip 37: pie filling'),
    (N'2025-11-06T06:00:00', 10, 23, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-06T06:00:00', 23, 11, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-06T06:00:00', 29, 6, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-06T07:00:00', 29, 6, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 38'),
    (N'2025-11-06T08:00:00', 29, 6, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 38'),
    (N'2025-11-06T09:00:00', 10, 23, 13, 1, 2, 28, 29, N'Trip 38: restaurant kitchen'),
    (N'2025-11-06T09:00:00', 23, 11, 13, 1, 2, 28, 29, N'Trip 38: restaurant kitchen'),
    (N'2025-11-06T09:00:00', 29, 6, 13, 2, 2, 28, 29, N'Trip 38: restaurant kitchen'),
    (N'2025-11-07T06:00:00', 29, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-07T07:00:00', 29, 3, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 39'),
    (N'2025-11-07T08:00:00', 29, 3, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 39'),
    (N'2025-11-07T09:00:00', 29, 3, 13, 2, 2, 28, 29, N'Trip 39: restaurant kitchen'),
    (N'2025-11-08T06:00:00', 6, 2, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-08T06:00:00', 4, 2, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-08T07:00:00', 6, 2, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 40'),
    (N'2025-11-08T07:00:00', 4, 2, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 40'),
    (N'2025-11-08T08:00:00', 6, 2, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 40'),
    (N'2025-11-08T08:00:00', 4, 2, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 40'),
    (N'2025-11-08T09:00:00', 6, 2, 13, 2, 2, 3, 30, N'Trip 40: household groceries'),
    (N'2025-11-08T09:00:00', 4, 2, 13, 2, 2, 3, 30, N'Trip 40: household groceries'),
    (N'2025-11-10T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-11-10T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-11-10T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-11-11T06:00:00', 40, 10, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-11T06:00:00', 1, 12, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-11T07:00:00', 1, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 41'),
    (N'2025-11-11T08:00:00', 1, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 41'),
    (N'2025-11-11T09:00:00', 40, 10, 13, 1, 2, 4, 31, N'Trip 41: pumpkin and apple pies'),
    (N'2025-11-11T09:00:00', 1, 12, 13, 2, 2, 4, 31, N'Trip 41: pumpkin and apple pies'),
    (N'2025-11-13T06:00:00', 10, 26, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-13T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-11-13T06:00:00', 16, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-13T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 42'),
    (N'2025-11-13T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 42'),
    (N'2025-11-13T09:00:00', 10, 26, 13, 1, 2, 28, 32, N'Trip 42: restaurant kitchen'),
    (N'2025-11-13T09:00:00', 14, 10, 13, 2, 2, 28, 32, N'Trip 42: restaurant kitchen'),
    (N'2025-11-13T09:00:00', 16, 4, 13, 1, 2, 28, 32, N'Trip 42: restaurant kitchen'),
    (N'2025-11-14T06:00:00', 16, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-14T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-14T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 43'),
    (N'2025-11-14T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 43'),
    (N'2025-11-14T09:00:00', 16, 4, 13, 1, 2, 28, 32, N'Trip 43: restaurant kitchen'),
    (N'2025-11-14T09:00:00', 28, 7, 13, 2, 2, 28, 32, N'Trip 43: restaurant kitchen'),
    (N'2025-11-15T06:00:00', 10, 19, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-15T06:00:00', 14, 12, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-11-15T06:00:00', 25, 9, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-15T07:00:00', 14, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 44'),
    (N'2025-11-15T08:00:00', 14, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 44'),
    (N'2025-11-15T09:00:00', 10, 19, 13, 1, 2, 7, 33, N'Trip 44: castle kitchen'),
    (N'2025-11-15T09:00:00', 14, 12, 13, 2, 2, 7, 33, N'Trip 44: castle kitchen'),
    (N'2025-11-15T09:00:00', 25, 9, 13, 1, 2, 7, 33, N'Trip 44: castle kitchen'),
    (N'2025-11-17T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-11-17T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-11-17T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-11-18T06:00:00', 51, 4, 13, 1, 1, 19, NULL, N'Supplier receipt'),
    (N'2025-11-18T06:00:00', 49, 5, 13, 1, 1, 14, NULL, N'Supplier receipt'),
    (N'2025-11-18T07:00:00', 51, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 45'),
    (N'2025-11-18T07:00:00', 49, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 45'),
    (N'2025-11-18T08:00:00', 51, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 45'),
    (N'2025-11-18T08:00:00', 49, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 45'),
    (N'2025-11-18T09:00:00', 51, 4, 13, 2, 2, 4, 34, N'Trip 45: tart toppings'),
    (N'2025-11-18T09:00:00', 49, 5, 13, 2, 2, 4, 34, N'Trip 45: tart toppings'),
    (N'2025-11-20T06:00:00', 10, 25, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-20T06:00:00', 23, 11, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-20T06:00:00', 29, 4, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-20T07:00:00', 29, 4, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 46'),
    (N'2025-11-20T08:00:00', 29, 4, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 46'),
    (N'2025-11-20T09:00:00', 10, 25, 13, 1, 2, 28, 35, N'Trip 46: restaurant kitchen'),
    (N'2025-11-20T09:00:00', 23, 11, 13, 1, 2, 28, 35, N'Trip 46: restaurant kitchen'),
    (N'2025-11-20T09:00:00', 29, 4, 13, 2, 2, 28, 35, N'Trip 46: restaurant kitchen'),
    (N'2025-11-21T06:00:00', 29, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-21T07:00:00', 29, 5, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 47'),
    (N'2025-11-21T08:00:00', 29, 5, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 47'),
    (N'2025-11-21T09:00:00', 29, 5, 13, 2, 2, 28, 35, N'Trip 47: restaurant kitchen'),
    (N'2025-11-22T06:00:00', 10, 4, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-22T06:00:00', 16, 1, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-22T06:00:00', 25, 2, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-22T09:00:00', 10, 4, 13, 1, 2, 6, 36, N'Trip 48: rock farm family supper'),
    (N'2025-11-22T09:00:00', 16, 1, 13, 1, 2, 6, 36, N'Trip 48: rock farm family supper'),
    (N'2025-11-22T09:00:00', 25, 2, 13, 1, 2, 6, 36, N'Trip 48: rock farm family supper'),
    (N'2025-11-24T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-11-24T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-11-24T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-11-25T06:00:00', 4, 19, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-25T06:00:00', 6, 7, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-25T07:00:00', 4, 19, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 49'),
    (N'2025-11-25T07:00:00', 6, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 49'),
    (N'2025-11-25T08:00:00', 4, 19, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 49'),
    (N'2025-11-25T08:00:00', 6, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 49'),
    (N'2025-11-25T09:00:00', 4, 19, 13, 2, 2, 4, 37, N'Trip 49: pie filling'),
    (N'2025-11-25T09:00:00', 6, 7, 13, 2, 2, 4, 37, N'Trip 49: pie filling'),
    (N'2025-11-27T06:00:00', 10, 25, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-11-27T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-11-27T06:00:00', 16, 5, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-27T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 50'),
    (N'2025-11-27T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 50'),
    (N'2025-11-27T09:00:00', 10, 25, 13, 1, 2, 28, 38, N'Trip 50: restaurant kitchen'),
    (N'2025-11-27T09:00:00', 14, 10, 13, 2, 2, 28, 38, N'Trip 50: restaurant kitchen'),
    (N'2025-11-27T09:00:00', 16, 5, 13, 1, 2, 28, 38, N'Trip 50: restaurant kitchen'),
    (N'2025-11-28T06:00:00', 16, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-28T06:00:00', 28, 7, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-11-28T07:00:00', 28, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 51'),
    (N'2025-11-28T08:00:00', 28, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 51'),
    (N'2025-11-28T09:00:00', 16, 3, 13, 1, 2, 28, 38, N'Trip 51: restaurant kitchen'),
    (N'2025-11-28T09:00:00', 28, 7, 13, 2, 2, 28, 38, N'Trip 51: restaurant kitchen'),
    (N'2025-11-29T06:00:00', 4, 7, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-29T06:00:00', 6, 3, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-11-29T07:00:00', 4, 7, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 52'),
    (N'2025-11-29T07:00:00', 6, 3, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 52'),
    (N'2025-11-29T08:00:00', 4, 7, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 52'),
    (N'2025-11-29T08:00:00', 6, 3, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 52'),
    (N'2025-11-29T09:00:00', 4, 7, 13, 2, 2, 24, 39, N'Trip 52: class fruit snack'),
    (N'2025-11-29T09:00:00', 6, 3, 13, 2, 2, 24, 39, N'Trip 52: class fruit snack'),
    (N'2025-12-01T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-12-01T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-12-01T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-12-02T06:00:00', 40, 10, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-12-02T06:00:00', 1, 12, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-12-02T07:00:00', 1, 12, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 53'),
    (N'2025-12-02T08:00:00', 1, 12, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 53'),
    (N'2025-12-02T09:00:00', 40, 10, 13, 1, 2, 4, 40, N'Trip 53: pumpkin and apple pies'),
    (N'2025-12-02T09:00:00', 1, 12, 13, 2, 2, 4, 40, N'Trip 53: pumpkin and apple pies'),
    (N'2025-12-06T06:00:00', 10, 2, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-12-06T06:00:00', 14, 1, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-12-06T07:00:00', 14, 1, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 56'),
    (N'2025-12-06T08:00:00', 14, 1, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 56'),
    (N'2025-12-06T09:00:00', 10, 2, 13, 1, 2, 31, 42, N'Trip 56: household soup'),
    (N'2025-12-06T09:00:00', 14, 1, 13, 2, 2, 31, 42, N'Trip 56: household soup'),
    (N'2025-12-08T06:00:00', 4, 9, 13, 1, 1, 1, NULL, N'Orchard surplus'),
    (N'2025-12-08T13:00:00', 4, 1, 13, 1, 5, NULL, NULL, N'Bruised apples'),
    (N'2025-12-08T14:00:00', 4, 7, 13, 1, 2, 20, NULL, N'Market stall sale'),
    (N'2025-12-09T06:00:00', 4, 40, 13, 1, 1, 1, NULL, N'Harvest'),
    (N'2025-12-09T07:00:00', 4, 40, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 57'),
    (N'2025-12-09T08:00:00', 4, 40, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 57'),
    (N'2025-12-09T09:00:00', 4, 40, 13, 2, 2, 4, 43, N'Trip 57: tart toppings'),
    (N'2025-12-12T06:00:00', 10, 27, 13, 1, 1, 16, NULL, N'Supplier receipt'),
    (N'2025-12-12T06:00:00', 14, 10, 13, 1, 1, 15, NULL, N'Supplier receipt'),
    (N'2025-12-12T06:00:00', 16, 3, 13, 1, 1, 18, NULL, N'Supplier receipt'),
    (N'2025-12-12T07:00:00', 14, 10, 13, 1, 3, NULL, NULL, N'To Cold Cellar for trip 59'),
    (N'2025-12-12T08:00:00', 14, 10, 13, 2, 4, NULL, NULL, N'From Main Barn for trip 59'),
    (N'2025-12-12T09:00:00', 10, 27, 13, 1, 2, 28, 44, N'Trip 59: restaurant kitchen'),
    (N'2025-12-12T09:00:00', 14, 10, 13, 2, 2, 28, 44, N'Trip 59: restaurant kitchen'),
    (N'2025-12-12T09:00:00', 16, 3, 13, 1, 2, 28, 44, N'Trip 59: restaurant kitchen');
