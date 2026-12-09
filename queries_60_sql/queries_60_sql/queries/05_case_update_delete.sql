-- 05. CASE, UPDATE AND DELETE
-- CASE шарт бойынша мән шығарады.
-- UPDATE және DELETE мысалдары транзакциямен берілген.
-- ROLLBACK орындалған өзгерістерді кері қайтарады, бастапқы деректер сақталады.

-- 1. CASE: хабарландыру мәртебесін қазақша сипаттау
SELECT listing_id, status,
       CASE
           WHEN status = 'active' THEN 'Белсенді'
           WHEN status = 'sold' THEN 'Сатылған'
           WHEN status = 'rented' THEN 'Жалға берілген'
           ELSE 'Белсенді емес'
       END AS status_description
FROM listings;

-- 2. CASE: агент жалақысының деңгейін анықтау
SELECT agent_id, first_name, salary,
       CASE
           WHEN salary >= 300000 THEN 'Жоғары'
           WHEN salary >= 270000 THEN 'Орташа'
           ELSE 'Төмен'
       END AS salary_level
FROM agents;

-- 3. CASE: төлем мәртебесін түсіндіру
SELECT payment_id, amount,
       CASE
           WHEN status = 'paid' THEN 'Төленген'
           WHEN status = 'pending' THEN 'Күтілуде'
           WHEN status = 'failed' THEN 'Қате'
           ELSE 'Қайтарылған'
       END AS payment_description
FROM payments;

-- 4. COALESCE: мекенжайы жоқ болса, мәтін көрсету
SELECT p.property_id,
       COALESCE(pa.city, 'Қала көрсетілмеген') AS city
FROM properties p
LEFT JOIN property_addresses pa ON p.property_id = pa.property_id;

-- 5. UPDATE: агент мәртебесін уақытша өзгерту.
-- Транзакция соңындағы ROLLBACK өзгерісті кері қайтарады.
BEGIN;
UPDATE agents
SET status = 'inactive'
WHERE agent_id = 4;
SELECT agent_id, status FROM agents WHERE agent_id = 4;
ROLLBACK;

-- 6. UPDATE: хабарландыру бағасын уақытша өзгерту.
-- ROLLBACK бастапқы бағаны қайтарады.
BEGIN;
UPDATE listings
SET price = price + 100000
WHERE listing_id = 1;
SELECT listing_id, price FROM listings WHERE listing_id = 1;
ROLLBACK;

-- 7. UPDATE: төлем мәртебесін уақытша өзгерту.
-- ROLLBACK бастапқы мәртебені сақтайды.
BEGIN;
UPDATE payments
SET status = 'paid'
WHERE payment_id = 4;
SELECT payment_id, status FROM payments WHERE payment_id = 4;
ROLLBACK;

-- 8. DELETE: бір пікірді уақытша жою мысалы.
-- ROLLBACK жойылған жазбаны қайтарады.
BEGIN;
DELETE FROM reviews
WHERE review_id = 3;
SELECT * FROM reviews;
ROLLBACK;

-- 9. DELETE: бір кездесуді уақытша жою мысалы.
-- ROLLBACK жойылған жазбаны қайтарады.
BEGIN;
DELETE FROM viewing_appointments
WHERE appointment_id = 5;
SELECT * FROM viewing_appointments;
ROLLBACK;

-- 10. CASE: мәміле бағасына қарай санат беру
SELECT deal_id, deal_price,
       CASE
           WHEN deal_price >= 50000000 THEN '50 млн және одан жоғары'
           WHEN deal_price >= 30000000 THEN '30-50 млн'
           ELSE '30 млн-нан төмен'
       END AS price_category
FROM deals;
