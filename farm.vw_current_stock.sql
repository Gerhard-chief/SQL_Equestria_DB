CREATE VIEW farm.vw_current_stock AS
SELECT 
sm.id_products, sm.storage_place_id, SUM(sm.quantity * coefficient) as stock_quantity
FROM [SQL_Equestria].[farm].[stock_movements] sm
join farm.movement_types mt
on mt.id_movement_type = sm.id_movement_type
group by sm.id_products, sm.storage_place_id