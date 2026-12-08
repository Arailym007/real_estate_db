-- 1. Жылжымайтын мүлік түрлері бойынша нысандар санын есептеу
SELECT pt.type_name, COUNT(p.property_id) AS property_count
FROM property_types pt
LEFT JOIN properties p ON p.property_type_id = pt.property_type_id
GROUP BY pt.type_name
ORDER BY property_count DESC;

-- 2. Хабарландыру түрі бойынша орташа бағаны есептеу
SELECT listing_type, ROUND(AVG(price), 2) AS average_price
FROM listings
GROUP BY listing_type;

-- 3. Мәртебесі бойынша хабарландыру санын есептеу
SELECT status, COUNT(*) AS listings_count
FROM listings
GROUP BY status;

-- 4. Аяқталған мәмілелердің жалпы құнын есептеу
SELECT SUM(deal_price) AS completed_deals_value
FROM deals
WHERE status = 'completed';
