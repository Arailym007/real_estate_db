-- 03. AGGREGATION
-- COUNT, SUM, AVG, MIN, MAX агрегаттық функциялары және GROUP BY.

-- 1. Әр қаладағы сатушылар санын есептеу
SELECT city, COUNT(*) AS sellers_count
FROM sellers
GROUP BY city;

-- 2. Әр қаладағы сатып алушылар санын есептеу
SELECT city, COUNT(*) AS buyers_count
FROM buyers
GROUP BY city;

-- 3. Агенттердің орташа жалақысын есептеу
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM agents;

-- 4. Ең жоғары және ең төмен жалақыны табу
SELECT MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM agents;

-- 5. Әр мәртебедегі хабарландыру санын есептеу
SELECT status, COUNT(*) AS listings_count
FROM listings
GROUP BY status;

-- 6. Сату және жалға беру хабарландыруларының санын есептеу
SELECT listing_type, COUNT(*) AS total_listings
FROM listings
GROUP BY listing_type;

-- 7. Әр агент жасаған мәмілелер санын есептеу
SELECT agent_id, COUNT(*) AS deals_count
FROM deals
GROUP BY agent_id;

-- 8. Әр мәміле мәртебесі бойынша жалпы мәміле сомасын есептеу
SELECT status, SUM(deal_price) AS total_deal_amount
FROM deals
GROUP BY status;

-- 9. Төлем тәсілі бойынша төлемдердің жалпы сомасын есептеу
SELECT payment_method, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method;

-- 10. Екі немесе одан көп хабарландыруы бар агенттерді көрсету
SELECT agent_id, COUNT(*) AS listings_count
FROM listings
GROUP BY agent_id
HAVING COUNT(*) >= 2;
