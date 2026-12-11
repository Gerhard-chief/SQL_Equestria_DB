-- SQL_Equestria | Farm schema for SQL Server
-- Run once in an empty database. Creates schemas farm and MLP.
-- Tables in creation order
-- 01. farm.products
-- 02. farm.stock_batches
-- 03. MLP.locations
-- 04. MLP.calendar
-- 05. MLP.holidays
-- 06. MLP.weather_daily
-- 07. farm.movement_types
-- 08. MLP.employees
-- 09. farm.storage_places
-- 10. farm.order_status
-- 11. farm.delivery_status
-- 12. farm.delivery_methods
-- 13. farm.delivery_routes
-- 14. farm.orders
-- 15. farm.order_items
-- 16. farm.delivery
-- 17. farm.delivery_items
-- 18. farm.stock_movements

CREATE SCHEMA farm;
GO
CREATE SCHEMA MLP;
GO

-- 01. Product catalog
CREATE TABLE farm.products (
    id_products               INT             IDENTITY(1, 1) PRIMARY KEY,
    name_products             NVARCHAR(50)    NOT NULL,
    variety                   NVARCHAR(50)    NULL,
    type_product              NVARCHAR(50)    NOT NULL,
    shelf_life_days           SMALLINT        NOT NULL,
    retail_price              DECIMAL(12,2)   NULL,
    base_unit                 NVARCHAR(20)    NOT NULL,
    kg_per_base_unit          DECIMAL(8,3)    NOT NULL,
    storage_temp_min          DECIMAL(5,2)    NOT NULL,
    storage_temp_max          DECIMAL(5,2)    NOT NULL,
    storage_conditions        NVARCHAR(100)   NULL,

    CONSTRAINT UQ_products_name_variety UNIQUE (name_products, variety),
    CONSTRAINT CK_products_min_max CHECK (storage_temp_min <= storage_temp_max),
    CONSTRAINT CK_products_shelf_life CHECK (shelf_life_days >= 0),
    CONSTRAINT CK_products_retail_price CHECK (retail_price >= 0),
    CONSTRAINT CK_products_unit_weight CHECK (
    kg_per_base_unit > 0
    AND (base_unit <> N'kg' OR kg_per_base_unit = 1))
);

-- 02. Stock batches
CREATE TABLE farm.stock_batches (
    id_batch                  INT             IDENTITY(1, 1) PRIMARY KEY,
    id_products               INT             NOT NULL,
    quality_start_date        DATE            NOT NULL, -- Date of harvest or production, including for purchased stock.

    CONSTRAINT FK_stock_batches_products
        FOREIGN KEY (id_products) REFERENCES farm.products (id_products),
    CONSTRAINT UQ_stock_batches_batch_product UNIQUE (id_batch, id_products)
);

-- 03. Locations
CREATE TABLE MLP.locations (
    id_location               INT             IDENTITY(1, 1) PRIMARY KEY,
    region                    NVARCHAR(50)    NULL,
    name_location             NVARCHAR(100)   NOT NULL,
    city_location             NVARCHAR(50)    NULL,
    street_location           NVARCHAR(50)    NULL,
    house_number              NVARCHAR(50)    NULL,
    location_type             NVARCHAR(50)    NULL,
    description_location      NVARCHAR(255)   NULL,
    is_active                 BIT             NOT NULL DEFAULT (1)
);

-- 04. Calendar dates
CREATE TABLE MLP.calendar (
    calendar_date             DATE            NOT NULL,
    calendar_year   AS YEAR(calendar_date),
    calendar_month  AS MONTH(calendar_date),
    month_start     AS DATEFROMPARTS(YEAR(calendar_date), MONTH(calendar_date), 1),

    CONSTRAINT PK_calendar PRIMARY KEY (calendar_date)
);

-- 05. Holiday dates and venues
CREATE TABLE MLP.holidays (
    id_holiday                INT             IDENTITY(1, 1) PRIMARY KEY,
    holiday_date              DATE            NOT NULL,
    holiday_name              NVARCHAR(80)    NOT NULL,
    id_location               INT             NULL,

    CONSTRAINT FK_holidays_calendar FOREIGN KEY (holiday_date)
        REFERENCES MLP.calendar (calendar_date),
    CONSTRAINT FK_holidays_location FOREIGN KEY (id_location)
        REFERENCES MLP.locations (id_location),
    CONSTRAINT UQ_holidays_date_name_location
        UNIQUE (holiday_date, holiday_name, id_location)
);

-- 06. Daily weather by location
CREATE TABLE MLP.weather_daily (
    weather_date              DATE            NOT NULL,
    id_location               INT             NOT NULL,
    weather_type              NVARCHAR(30)    NOT NULL,
    temperature_c             DECIMAL(4,1)    NOT NULL,
    wind_kmh                  DECIMAL(5,1)    NOT NULL,
    weather_note              NVARCHAR(250)   NULL,

    CONSTRAINT PK_weather_daily PRIMARY KEY (weather_date, id_location),
    CONSTRAINT FK_weather_daily_calendar FOREIGN KEY (weather_date)
        REFERENCES MLP.calendar (calendar_date),
    CONSTRAINT FK_weather_daily_location FOREIGN KEY (id_location)
        REFERENCES MLP.locations (id_location),
    CONSTRAINT CK_weather_daily_wind CHECK (wind_kmh >= 0),
    CONSTRAINT CK_weather_daily_type CHECK (weather_type IN (
        N'Clear', N'Cloudy', N'Rain', N'Storm', N'Fog', N'Snow', N'Blizzard'
    ))
);

-- 07. Stock movement types
CREATE TABLE farm.movement_types (
    id_movement_type          INT             IDENTITY(1, 1) PRIMARY KEY,
    name_movement_type        NVARCHAR(50)    NOT NULL,
    coefficient               SMALLINT        NOT NULL,

    CONSTRAINT UQ_name_movement_type UNIQUE(name_movement_type),
    CONSTRAINT CK_coefficient_movement_types CHECK (coefficient IN (-1, 1))
);

-- 08. Employees
CREATE TABLE MLP.employees (
    id_employee               INT             IDENTITY(1, 1) PRIMARY KEY,
    name_employee             NVARCHAR(50)    NOT NULL,
    role_employee             NVARCHAR(50)    NOT NULL,
    id_location_employee      INT             NULL,
    is_active                 BIT             NOT NULL DEFAULT 1,

    CONSTRAINT FK_employees_locations
        FOREIGN KEY (id_location_employee)
        REFERENCES MLP.locations (id_location)
);

-- 09. Storage places
CREATE TABLE farm.storage_places (
    storage_place_id          INT             IDENTITY(1, 1) PRIMARY KEY,
    place_name                NVARCHAR(50)    NOT NULL,
    capacity_kg               SMALLINT        NOT NULL,

    CONSTRAINT UQ_place_name UNIQUE(place_name),
    CONSTRAINT CK_capacity_kg CHECK (capacity_kg > 0)
);

-- 10. Order statuses
CREATE TABLE farm.order_status (
    id_order_status           INT             IDENTITY(1, 1) PRIMARY KEY,
    name_status               NVARCHAR(30)    NOT NULL,

    CONSTRAINT UQ_name_status UNIQUE (name_status)
);

-- 11. Delivery statuses
CREATE TABLE farm.delivery_status (
    id_delivery_status        INT             IDENTITY(1, 1) PRIMARY KEY,
    name_status               NVARCHAR(30)    NOT NULL,

    CONSTRAINT UQ_delivery_status UNIQUE (name_status)
);

-- 12. Delivery methods
CREATE TABLE farm.delivery_methods (
    id_delivery_methods        INT             IDENTITY(1, 1) PRIMARY KEY,
    name_methods               NVARCHAR(30)    NOT NULL,
    load_capacity              SMALLINT        NULL,
    full_load_handling_minutes SMALLINT        NULL,

    CONSTRAINT UQ_delivery_methods UNIQUE (name_methods),
    CONSTRAINT CK_load_capacity    CHECK (load_capacity > 0)
);

-- 13. Delivery routes
CREATE TABLE farm.delivery_routes (
    id_delivery_routes        INT             IDENTITY(1, 1) PRIMARY KEY,
    name_routes               NVARCHAR(30)    NOT NULL,
    id_routes_locations       INT             NOT NULL,
    id_weather_location       INT             NULL, -- Pickup has no travel exposure.
    id_delivery_methods       INT             NOT NULL,
    outbound_minutes          INT             NULL,
    return_minutes            INT             NULL,
    distance_km               DECIMAL(10,2)   NULL,

    CONSTRAINT UQ_delivery_routes UNIQUE (name_routes),

    CONSTRAINT FK_delivery_routes_weather_location
        FOREIGN KEY (id_weather_location)
        REFERENCES MLP.locations (id_location),

    CONSTRAINT FK_id_routes_locations
        FOREIGN KEY (id_routes_locations)
        REFERENCES MLP.locations (id_location),

    CONSTRAINT FK_id_delivery_methods
        FOREIGN KEY (id_delivery_methods)
        REFERENCES farm.delivery_methods (id_delivery_methods),

    CONSTRAINT UQ_id_routes_locations_id_delivery_methods UNIQUE (id_routes_locations, id_delivery_methods)
);

-- 14. Orders
CREATE TABLE farm.orders (
    id_order                  INT             IDENTITY(1, 1) PRIMARY KEY,
    order_date                DATETIME2(0)    NOT NULL DEFAULT (SYSDATETIME()),
    id_employee_seller        INT             NOT NULL,
    id_employee_customer      INT             NOT NULL,
    id_order_status           INT             NOT NULL,

    CONSTRAINT FK_orders_seller_employee
        FOREIGN KEY (id_employee_seller)
        REFERENCES MLP.employees (id_employee),

    CONSTRAINT FK_orders_buyer_employee
        FOREIGN KEY (id_employee_customer)
        REFERENCES MLP.employees (id_employee),

    CONSTRAINT FK_id_order_status
        FOREIGN KEY (id_order_status)
        REFERENCES farm.order_status (id_order_status)
);

-- 15. Order lines and agreed prices
CREATE TABLE farm.order_items (
    id_order_item             INT             IDENTITY(1, 1) PRIMARY KEY,
    id_order                  INT             NOT NULL,
    id_products               INT             NOT NULL,
    quantity                  DECIMAL(12,3)   NOT NULL,
    regular_unit_price        DECIMAL(12,2)   NOT NULL, -- Price before discount when the order was placed.
    unit_price                DECIMAL(12,2)   NOT NULL, -- Agreed price per base unit.
    discount_reason           NVARCHAR(100)   NULL,

    CONSTRAINT FK_id_order
        FOREIGN KEY (id_order)
        REFERENCES farm.orders (id_order),

    CONSTRAINT FK_id_products
        FOREIGN KEY (id_products)
        REFERENCES farm.products (id_products),

    CONSTRAINT CK_order_items_quantity CHECK (quantity > 0),
    CONSTRAINT UQ_order_items_order_product UNIQUE (id_order, id_products),
    CONSTRAINT CK_order_items_unit_price CHECK (unit_price BETWEEN 0 AND regular_unit_price),
    CONSTRAINT CK_order_items_discount CHECK (
        (unit_price = regular_unit_price AND discount_reason IS NULL)
        OR (unit_price < regular_unit_price AND discount_reason IS NOT NULL AND LEN(discount_reason) > 0)
    )
);

-- 16. Deliveries
CREATE TABLE farm.delivery (
    id_delivery               INT             IDENTITY(1, 1) PRIMARY KEY,
    planning_delivery_date    DATETIME2(0)    NOT NULL, 
    fact_delivery_date        DATETIME2(0)    NULL,
    id_order                  INT             NOT NULL,
    id_employee_delivery      INT             NULL,
    id_delivery_location      INT             NOT NULL,
    id_delivery_status        INT             NOT NULL,
    id_delivery_route         INT             NOT NULL,
    loading_started_at        DATETIME2(0)    NULL,
    departed_at               DATETIME2(0)    NULL,
    returned_at               DATETIME2(0)    NULL,

    CONSTRAINT FK_id_order_delivery
        FOREIGN KEY (id_order)
        REFERENCES farm.orders (id_order),

    CONSTRAINT FK_employee_delivery
        FOREIGN KEY (id_employee_delivery)
        REFERENCES MLP.employees (id_employee),

    CONSTRAINT FK_id_delivery_status
        FOREIGN KEY (id_delivery_status)
        REFERENCES farm.delivery_status (id_delivery_status),

    CONSTRAINT FK_delivery_locations
        FOREIGN KEY (id_delivery_location)
        REFERENCES MLP.locations (id_location),

    CONSTRAINT FK_id_delivery_route
        FOREIGN KEY (id_delivery_route)
        REFERENCES farm.delivery_routes (id_delivery_routes),

    CONSTRAINT UQ_delivery_id_order
        UNIQUE (id_delivery, id_order),

    CONSTRAINT CK_delivery_loading_before_departure CHECK (
        departed_at IS NULL
        OR (loading_started_at IS NOT NULL AND loading_started_at <= departed_at)
    ),

    CONSTRAINT CK_delivery_timeline CHECK (
        (
            departed_at IS NULL
            OR fact_delivery_date IS NULL
            OR fact_delivery_date >= departed_at
        )
        AND (
            returned_at IS NULL
            OR (
                departed_at IS NOT NULL
                AND fact_delivery_date IS NOT NULL
                AND returned_at >= fact_delivery_date
            )
        )
    )
);

-- 17. Delivery lines
CREATE TABLE farm.delivery_items (
    id_delivery_item          INT             IDENTITY(1, 1) PRIMARY KEY,
    id_order                  INT             NOT NULL,
    id_delivery               INT             NOT NULL,
    id_products               INT             NOT NULL,
    quantity                  DECIMAL(12,3)   NOT NULL,

    CONSTRAINT CK_delivery_items_quantity CHECK (quantity > 0),

    CONSTRAINT UQ_delivery_items_delivery_product UNIQUE (id_delivery, id_products),

    CONSTRAINT FK_id_delivery
        FOREIGN KEY (id_delivery, id_order)
        REFERENCES farm.delivery (id_delivery, id_order),

    CONSTRAINT FK_id_order_items
        FOREIGN KEY (id_order, id_products)
        REFERENCES farm.order_items (id_order, id_products)
);

-- 18. Stock movements by batch
CREATE TABLE farm.stock_movements (
    id_movement               INT             IDENTITY(1, 1) PRIMARY KEY,
    id_batch                  INT             NOT NULL,
    date_move                 DATETIME2(0)    NOT NULL DEFAULT (SYSDATETIME()),
    id_products               INT             NOT NULL,
    quantity                  DECIMAL(12,3)   NOT NULL,
    id_employee               INT             NOT NULL,
    storage_place_id          INT             NOT NULL,
    id_counterparty_location  INT             NULL,
    id_movement_type          INT             NOT NULL,
    id_delivery               INT             NULL,
    movement_note             NVARCHAR(250)   NULL,

    CONSTRAINT CK_stock_movements_quantity CHECK (quantity > 0),

    CONSTRAINT FK_stock_movements_batch_product
        FOREIGN KEY (id_batch, id_products)
        REFERENCES farm.stock_batches (id_batch, id_products),

    CONSTRAINT FK_stock_movements_employees
        FOREIGN KEY (id_employee)
        REFERENCES MLP.employees (id_employee),

    CONSTRAINT FK_stock_movements_storage
        FOREIGN KEY (storage_place_id)
        REFERENCES farm.storage_places (storage_place_id),

    CONSTRAINT FK_stock_movements_counterparty_locations
        FOREIGN KEY (id_counterparty_location)
        REFERENCES MLP.locations (id_location),

    CONSTRAINT FK_stock_movements_type
        FOREIGN KEY (id_movement_type)
        REFERENCES farm.movement_types (id_movement_type),

    CONSTRAINT FK_stock_movements_delivery_items
        FOREIGN KEY (id_delivery, id_products)
        REFERENCES farm.delivery_items (id_delivery, id_products)
);
