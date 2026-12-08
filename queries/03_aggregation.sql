-- 1. Count properties by property type
SELECT pt.type_name, COUNT(p.property_id) AS property_count
FROM property_types pt
LEFT JOIN properties p ON p.property_type_id = pt.property_type_id
GROUP BY pt.type_name
ORDER BY property_count DESC;

-- 2. Average listing price by listing type
SELECT listing_type, ROUND(AVG(price), 2) AS average_price
FROM listings
GROUP BY listing_type;

-- 3. Number of listings by status
SELECT status, COUNT(*) AS listings_count
FROM listings
GROUP BY status;

-- 4. Total value of completed deals
SELECT SUM(deal_price) AS completed_deals_value
FROM deals
WHERE status = 'completed';
