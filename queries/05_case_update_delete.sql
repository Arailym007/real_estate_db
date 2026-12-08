-- 1. Хабарландыруларды бағасы бойынша санаттарға бөлу
SELECT listing_id, price,
       CASE
           WHEN price >= 70000000 THEN 'High'
           WHEN price >= 40000000 THEN 'Medium'
           ELSE 'Affordable'
       END AS price_category
FROM listings;

-- 2. UPDATE командасының мысалы (орындау үшін түсініктемеден алып тастаңыз)
-- UPDATE listings
-- SET status = 'inactive'
-- WHERE listing_id = 6;

-- 3. DELETE командасының мысалы (орындау үшін түсініктемеден алып тастаңыз)
-- DELETE FROM property_features
-- WHERE feature_id = 14;

-- Үлгілік деректерді сақтап қалу үшін UPDATE және DELETE мысалдары түсініктеме ретінде қалдырылған.
