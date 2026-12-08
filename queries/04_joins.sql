-- 1. Нысандарды түрі және сатушысымен бірге көрсету
SELECT p.property_id, pt.type_name, p.area_sqm,
       s.first_name || ' ' || s.last_name AS seller_name
FROM properties p
JOIN property_types pt ON pt.property_type_id = p.property_type_id
JOIN sellers s ON s.seller_id = p.seller_id;

-- 2. Хабарландыруларды мекенжайы және агентімен бірге көрсету
SELECT l.listing_id, l.listing_type, l.price, l.status,
       pa.city, pa.street,
       a.first_name || ' ' || a.last_name AS agent_name
FROM listings l
JOIN properties p ON p.property_id = l.property_id
JOIN property_addresses pa ON pa.property_id = p.property_id
JOIN agents a ON a.agent_id = l.agent_id;

-- 3. Нысанды көру кездесулерін сатып алушы және агентпен бірге көрсету
SELECT va.appointment_date, va.status,
       b.first_name || ' ' || b.last_name AS buyer_name,
       a.first_name || ' ' || a.last_name AS agent_name
FROM viewing_appointments va
JOIN buyers b ON b.buyer_id = va.buyer_id
JOIN agents a ON a.agent_id = va.agent_id;

-- 4. Мәмілелерді оларға қатысты хабарландырулармен көрсету
SELECT d.deal_id, d.deal_date, d.deal_price, d.status,
       l.listing_type, l.listing_id
FROM deals d
JOIN listings l ON l.listing_id = d.listing_id;
