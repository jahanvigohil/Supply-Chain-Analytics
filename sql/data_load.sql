LOAD DATA LOCAL INFILE 'D:/Jahanvi/DA/Supply-Chain-Analytics/data/shipment.csv'
INTO TABLE shipments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(shipment_id, type, @shipment_date, product_category, origin, O_Country, destination, D_Country, value, freight_cost, customs_clearance_time_days, delivery_status)
SET date = STR_TO_DATE(@shipment_date, '%d-%m-%Y');

LOAD DATA LOCAL INFILE 'D:/Jahanvi/DA/Supply-Chain-Analytics/data/customer.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, @acquisition_date, acquisition_cost_usd, market_segment, supplier_id, order_id, @order_date, order_value_usd, @payment_date, satisfaction_score, support_tickets, lead_time_days)
SET acquisition_date = STR_TO_DATE(@acquisition_date, '%d-%m-%Y'),
order_date = STR_TO_DATE(@order_date, '%d-%m-%Y'),
payment_date = STR_TO_DATE(@payment_date, '%d-%m-%Y');

LOAD DATA LOCAL INFILE 'D:/Jahanvi/DA/Supply-Chain-Analytics/data/logistics_performance.csv'
INTO TABLE logistics_performance
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@date, region, carrier, shipments_processed, delay_hours_avg, fuel_price_usd_per_barrel, warehouse_utilization_percent, damage_claims_count)
SET date = STR_TO_DATE(@date, '%d-%m-%Y');