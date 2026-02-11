-- =====================================================
-- Supply Chain Analytics – SQL Analysis
-- =====================================================

-- A. Shipment Operations Analysis
-- 1. Which product categories generate the highest shipment value?
SELECT product_category, SUM(value) AS total_shipment_value
FROM `shipments`
GROUP BY product_category
ORDER BY total_shipment_value DESC;

-- 2. What percentage of shipments are delivered successfully vs delayed?
SELECT delivery_status, COUNT(*) AS shipment_count,
ROUND(
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2
) AS shipment_percentage
FROM shipments
GROUP BY delivery_status;

-- 3. Which origin–destination routes are most expensive?
SELECT origin, destination, MAX(value) AS max_shipment_value 
FROM `shipments` 
GROUP BY origin,destination 
ORDER BY max_shipment_value DESC 
LIMIT 10;


-- B. Customer Analysis
-- 4. Which market segments generate the highest total order value?
SELECT market_segment, SUM(order_value_usd) AS total_order_value 
FROM `customers`
GROUP BY market_segment
ORDER BY total_order_value DESC;

-- 5. Is higher lead time associated with lower satisfaction scores?
SELECT lead_time_days, AVG(satisfaction_score) AS avg_satisfaction 
FROM `customers` 
GROUP BY lead_time_days 
ORDER BY lead_time_days;

-- 6. Do customers with more support tickets show lower satisfaction?
SELECT support_tickets, AVG(satisfaction_score) AS avg_satisfaction 
FROM `customers` 
GROUP BY support_tickets 
ORDER BY support_tickets;


-- C. Logistics Performance Analysis
-- 7. How do average delay hours vary by region?
SELECT region, AVG(delay_hours_avg) AS avg_delay_hours 
FROM `logistics_performance` 
GROUP BY region 
ORDER BY avg_delay_hours;

-- 8. Does warehouse utilization correlate with damage claims?
SELECT region, AVG(warehouse_utilization_percent) AS avg_utilization, SUM(damage_claims_count) AS total_damage_claims 
FROM `logistics_performance` 
GROUP BY region;

-- 9. Are higher fuel prices associated with higher delays?
SELECT 
    region,
    ROUND(AVG(fuel_price_usd_per_barrel), 2) AS avg_fuel_price,
    ROUND(AVG(delay_hours_avg), 2) AS avg_delay_hours
FROM logistics_performance
GROUP BY region
ORDER BY avg_fuel_price DESC;


-- D. Cross-Domain Insights
-- 10. Do days with higher average delay hours show more delayed shipments?
SELECT 
    s.date,
    COUNT(*) AS total_shipments,
    SUM(CASE 
            WHEN s.delivery_status <> 'Delivered' THEN 1 
            ELSE 0 
        END) AS delayed_shipments,
    AVG(lp.delay_hours_avg) AS avg_delay_hours
FROM shipments s
JOIN logistics_performance lp
    ON s.date = lp.date
GROUP BY s.date
ORDER BY avg_delay_hours DESC;

-- 11. Is freight cost higher when fuel prices are higher (trend-level)?
SELECT s.date,
       AVG(s.freight_cost) AS avg_freight_cost,
       AVG(lp.fuel_price_usd_per_barrel) AS avg_fuel_price
FROM shipment s
JOIN logistics_performance lp
     ON s.date = lp.date
GROUP BY s.date
ORDER BY s.date;