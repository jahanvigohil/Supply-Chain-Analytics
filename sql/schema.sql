CREATE TABLE shipments (
    shipment_id VARCHAR(255),
    type VARCHAR(10),
    date DATE,
    product_category VARCHAR(100),
    origin VARCHAR(20),
    O_Country VARCHAR(20),
    destination VARCHAR(20),
    D_Country VARCHAR(20),
    value INT,
    freight_cost INT,
    customs_clearance_time_days FLOAT(5,1),
    delivery_status VARCHAR(20),
    INDEX (shipment_id)
);

CREATE TABLE customers (
    customer_id VARCHAR(255),
    acquisition_date DATE,
    acquisition_cost_usd INT,
    market_segment VARCHAR(20),
    supplier_id VARCHAR(20),
    order_id VARCHAR(20),
    order_date DATE,
    order_value_usd INT,
    payment_date DATE,
    satisfaction_score SMALLINT,
    support_tickets SMALLINT,
    lead_time_days SMALLINT,
    INDEX idx_cus (customer_id),
    INDEX idx_sup (supplier_id),
    INDEX idx_order (order_id)
);

CREATE TABLE logistics_performance (
    date DATE,
    region VARCHAR(20),
    carrier VARCHAR(50),
    shipments_processed INT,
    delay_hours_avg FLOAT(5,1),
    fuel_price_usd_per_barrel FLOAT(5,1),
    warehouse_utilization_percent INT,
    damage_claims_count INT,
    PRIMARY KEY (date, region, carrier)
);