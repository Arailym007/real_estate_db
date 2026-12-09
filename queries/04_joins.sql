-- 04. JOINS
-- INNER JOIN, LEFT JOIN, RIGHT JOIN және FULL OUTER JOIN мысалдары.

-- 1. INNER JOIN: агенттерді өз филиалдарымен бірге көрсету
SELECT a.agent_id, a.first_name, a.last_name, b.branch_name
FROM agents a
INNER JOIN branches b ON a.branch_id = b.branch_id;

-- 2. INNER JOIN: нысандарды сатушыларымен бірге көрсету
SELECT p.property_id, s.first_name, s.last_name, p.area_sqm
FROM properties p
INNER JOIN sellers s ON p.seller_id = s.seller_id;

-- 3. INNER JOIN: хабарландыру мен нысанның ауданын және бағасын көрсету
SELECT l.listing_id, p.property_id, p.area_sqm, l.price
FROM listings l
INNER JOIN properties p ON l.property_id = p.property_id;

-- 4. INNER JOIN: мәмілелерді агенттердің аты-жөнімен көрсету
SELECT d.deal_id, d.deal_price, a.first_name, a.last_name
FROM deals d
INNER JOIN agents a ON d.agent_id = a.agent_id;

-- 5. LEFT JOIN: барлық агенттер және олардың хабарландырулары
-- Хабарландыруы жоқ агенттер де нәтижеде қалады.
SELECT a.agent_id, a.first_name, l.listing_id, l.status
FROM agents a
LEFT JOIN listings l ON a.agent_id = l.agent_id
ORDER BY a.agent_id;

-- 6. LEFT JOIN: барлық нысандар және мекенжайлары
SELECT p.property_id, p.area_sqm, pa.city, pa.street
FROM properties p
LEFT JOIN property_addresses pa ON p.property_id = pa.property_id;

-- 7. RIGHT JOIN: барлық филиалдар және сол филиалдардағы агенттер
-- Оң жақтағы branches кестесінің барлық жазбалары сақталады.
SELECT a.agent_id, a.first_name, b.branch_id, b.branch_name
FROM agents a
RIGHT JOIN branches b ON a.branch_id = b.branch_id
ORDER BY b.branch_id;

-- 8. RIGHT JOIN: барлық сатып алушылар және олардың көру кездесулері
SELECT b.buyer_id, b.first_name, va.appointment_id, va.appointment_date
FROM viewing_appointments va
RIGHT JOIN buyers b ON va.buyer_id = b.buyer_id
ORDER BY b.buyer_id;

-- 9. FULL OUTER JOIN: барлық агенттер мен барлық комиссия жазбаларын байланыстыру
SELECT a.agent_id, a.first_name, c.commission_id, c.commission_amount
FROM agents a
FULL OUTER JOIN commissions c ON a.agent_id = c.agent_id
ORDER BY a.agent_id;

-- 10. Бірнеше INNER JOIN: мәміле, хабарландыру, нысан және мекенжай
SELECT d.deal_id, d.deal_price, l.listing_type,
       p.property_id, pa.city, pa.street
FROM deals d
INNER JOIN listings l ON d.listing_id = l.listing_id
INNER JOIN properties p ON l.property_id = p.property_id
INNER JOIN property_addresses pa ON p.property_id = pa.property_id;
