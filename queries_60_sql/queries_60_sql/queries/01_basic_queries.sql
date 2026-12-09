-- 01. BASIC QUERIES
-- Негізгі SELECT сұраныстары. Әр тапсырманы жеке орындауға болады.

-- 1. Барлық филиалдарды көрсету
SELECT *
FROM branches;

-- 2. Сатушылардың аты-жөні мен қаласын көрсету
SELECT first_name, last_name, city
FROM sellers;

-- 3. Сатып алушылардың электрондық пошталарын көрсету
SELECT first_name, last_name, email
FROM buyers;

-- 4. Агенттердің аты-жөні мен жалақысын көрсету
SELECT first_name, last_name, salary
FROM agents;

-- 5. Жылжымайтын мүлік түрлерін көрсету
SELECT property_type_id, type_name, description
FROM property_types;

-- 6. Нысандардың ауданы мен бөлме санын көрсету
SELECT property_id, area_sqm, rooms
FROM properties;

-- 7. Хабарландырулардың бағасы мен мәртебесін көрсету
SELECT listing_id, listing_type, price, currency, status
FROM listings;

-- 8. Мәмілелер туралы негізгі ақпаратты көрсету
SELECT deal_id, deal_type, deal_date, deal_price, status
FROM deals;

-- 9. Төлем сомалары мен төлем тәсілдерін көрсету
SELECT payment_id, amount, payment_method, status
FROM payments;

-- 10. Пікірлер мен бағаларды көрсету
SELECT review_id, rating, comment, review_date
FROM reviews;
