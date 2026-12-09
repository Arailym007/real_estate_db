-- 02. FILTERING
-- WHERE арқылы шарт қою, IN, BETWEEN, LIKE және NULL тексеру.

-- 1. Алматы қаласындағы сатушыларды көрсету
SELECT *
FROM sellers
WHERE city = 'Алматы';

-- 2. Жалақысы 280000 теңгеден жоғары агенттер
SELECT agent_id, first_name, last_name, salary
FROM agents
WHERE salary > 280000;

-- 3. Ауданы 80 мен 200 шаршы метр аралығындағы нысандар
SELECT property_id, area_sqm, rooms
FROM properties
WHERE area_sqm BETWEEN 80 AND 200;

-- 4. Сату немесе жалға беру хабарландыруларын таңдау
SELECT *
FROM listings
WHERE listing_type IN ('sale', 'rent');

-- 5. Белсенді хабарландыруларды көрсету
SELECT *
FROM listings
WHERE status = 'active';

-- 6. Бағасы 30000000-нан жоғары сату хабарландырулары
SELECT listing_id, price, listing_type
FROM listings
WHERE listing_type = 'sale'
  AND price > 30000000;

-- 7. Аты А әрпінен басталатын агенттер
SELECT agent_id, first_name, last_name
FROM agents
WHERE first_name LIKE 'А%';

-- 8. Филиал нөмірі көрсетілген агенттер
SELECT *
FROM agents
WHERE branch_id IS NOT NULL;

-- 9. 2026 жылғы мәмілелер
SELECT *
FROM deals
WHERE deal_date >= DATE '2026-01-01'
  AND deal_date < DATE '2027-01-01';

-- 10. Төлемі әлі төленбеген жазбалар
SELECT *
FROM payments
WHERE status = 'pending';
