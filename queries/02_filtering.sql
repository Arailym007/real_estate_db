-- 1. Ауданы 80 шаршы метрден асатын нысандар
SELECT property_id, area_sqm, rooms
FROM properties
WHERE area_sqm > 80;

-- 2. Бағасы 30–60 миллион теңге аралығындағы хабарландырулар
SELECT listing_id, price, currency, status
FROM listings
WHERE price BETWEEN 30000000 AND 60000000
  AND currency = 'KZT';

-- 3. Алматы қаласындағы сатып алушылар
SELECT buyer_id, first_name, last_name, city
FROM buyers
WHERE city = 'Алматы';

-- 4. Сатуға арналған хабарландырулар
SELECT listing_id, listing_type, price
FROM listings
WHERE listing_type = 'sale';
