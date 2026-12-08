-- 1. Categorize listings by price
SELECT listing_id, price,
       CASE
           WHEN price >= 70000000 THEN 'High'
           WHEN price >= 40000000 THEN 'Medium'
           ELSE 'Affordable'
       END AS price_category
FROM listings;

-- 2. Example UPDATE (uncomment to execute)
-- UPDATE listings
-- SET status = 'inactive'
-- WHERE listing_id = 6;

-- 3. Example DELETE (uncomment to execute)
-- DELETE FROM property_features
-- WHERE feature_id = 14;

-- UPDATE and DELETE examples are commented out to protect sample data.
