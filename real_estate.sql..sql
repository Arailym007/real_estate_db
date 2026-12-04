1)
SELECT
    pa.city,
    pt.type_name,
    ROUND(AVG(l.price / p.area_sqm), 2) AS avg_price_per_sqm
FROM listings l
JOIN properties p ON l.property_id = p.property_id
JOIN property_addresses pa ON p.property_id = pa.property_id
JOIN property_types pt ON p.property_type_id = pt.property_type_id
WHERE l.status = 'active'
    AND l.listing_type = 'sale'
GROUP BY pa.city, pt.type_name
ORDER BY avg_price_per_sqm DESC;
2)
SELECT
    a.agent_id,
    a.first_name,
    a.last_name,
    COUNT(d.deal_id) AS total_deals,
    COALESCE(SUM(d.deal_price), 0) AS total_sales,
    COALESCE(SUM(c.commission_amount), 0) AS total_commission
FROM agents a
LEFT JOIN deals d
    ON a.agent_id = d.agent_id
    AND d.status = 'completed'
LEFT JOIN commissions c
    ON d.deal_id = c.deal_id
    AND c.agent_id = a.agent_id
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY total_deals DESC, total_sales DESC;
3)
SELECT
    p.property_id,
    pt.type_name,
    pa.city,
    pa.street,
    p.area_sqm,
    l.price,
    l.listed_at,
    CURRENT_DATE - l.listed_at AS days_on_market
FROM listings l
JOIN properties p ON l.property_id = p.property_id
JOIN property_types pt
    ON p.property_type_id = pt.property_type_id
JOIN property_addresses pa
    ON p.property_id = pa.property_id
WHERE l.status = 'active'
    AND CURRENT_DATE - l.listed_at > 30
ORDER BY days_on_market DESC;

--
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

--
SELECT * FROM properties;
SELECT * FROM agents;
SELECT * FROM listings;
SELECT * FROM deals;
SELECT * FROM payments;
SELECT * FROM commissions;

