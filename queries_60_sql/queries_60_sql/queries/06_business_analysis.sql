-- 06. BUSINESS ANALYSIS
-- Жылжымайтын мүлік агенттігінің жұмысына арналған талдау сұраныстары.

-- 1. Қала және нысан түрі бойынша белсенді сату ұсыныстарының
-- бір шаршы метрінің орташа бағасын есептеу
SELECT pa.city, pt.type_name,
       ROUND(AVG(l.price / p.area_sqm), 2) AS avg_price_per_sqm
FROM listings l
INNER JOIN properties p ON l.property_id = p.property_id
INNER JOIN property_addresses pa ON p.property_id = pa.property_id
INNER JOIN property_types pt ON p.property_type_id = pt.property_type_id
WHERE l.status = 'active'
  AND l.listing_type = 'sale'
GROUP BY pa.city, pt.type_name
ORDER BY avg_price_per_sqm DESC;

-- 2. Әр агенттің аяқталған мәмілелер санын және жалпы сомасын есептеу
SELECT a.agent_id, a.first_name, a.last_name,
       COUNT(d.deal_id) AS completed_deals,
       COALESCE(SUM(d.deal_price), 0) AS total_sales
FROM agents a
LEFT JOIN deals d
  ON a.agent_id = d.agent_id AND d.status = 'completed'
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY total_sales DESC;

-- 3. Әр агенттің жалпы комиссия сомасын есептеу
SELECT a.agent_id, a.first_name, a.last_name,
       COALESCE(SUM(c.commission_amount), 0) AS total_commission
FROM agents a
LEFT JOIN commissions c ON a.agent_id = c.agent_id
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY total_commission DESC;

-- 4. 30 күннен артық нарықта тұрған белсенді хабарландырулар
SELECT l.listing_id, pa.city, pa.street, l.price, l.listed_at,
       CURRENT_DATE - l.listed_at AS days_on_market
FROM listings l
INNER JOIN properties p ON l.property_id = p.property_id
INNER JOIN property_addresses pa ON p.property_id = pa.property_id
WHERE l.status = 'active'
  AND CURRENT_DATE - l.listed_at > 30
ORDER BY days_on_market DESC;

-- 5. Әр қаладағы жылжымайтын мүлік нысандарының санын есептеу
SELECT pa.city, COUNT(p.property_id) AS properties_count
FROM properties p
INNER JOIN property_addresses pa ON p.property_id = pa.property_id
GROUP BY pa.city
ORDER BY properties_count DESC;

-- 6. Әр агент бойынша жоспарланған көру кездесулерінің санын есептеу
SELECT a.agent_id, a.first_name, a.last_name,
       COUNT(va.appointment_id) AS scheduled_appointments
FROM agents a
LEFT JOIN viewing_appointments va
  ON a.agent_id = va.agent_id AND va.status = 'scheduled'
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY scheduled_appointments DESC;

-- 7. Төленген және күтілудегі төлемдердің жалпы сомасын мәртебе бойынша есептеу
SELECT status, SUM(amount) AS total_payment_amount
FROM payments
GROUP BY status
ORDER BY total_payment_amount DESC;

-- 8. Әр нысанға тіркелген ерекшеліктер санын көрсету
SELECT p.property_id, pa.city, pa.street,
       COUNT(pf.feature_id) AS features_count
FROM properties p
LEFT JOIN property_addresses pa ON p.property_id = pa.property_id
LEFT JOIN property_features pf ON p.property_id = pf.property_id
GROUP BY p.property_id, pa.city, pa.street
ORDER BY features_count DESC;

-- 9. Әр агенттің орташа клиент бағасын есептеу
SELECT a.agent_id, a.first_name, a.last_name,
       ROUND(AVG(r.rating), 2) AS average_rating,
       COUNT(r.review_id) AS reviews_count
FROM agents a
LEFT JOIN reviews r ON a.agent_id = r.agent_id
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY average_rating DESC NULLS LAST;

-- 10. Мәміле бағасы мен төленген төлем сомасын салыстыру
SELECT d.deal_id, d.deal_price,
       COALESCE(SUM(CASE WHEN p.status = 'paid' THEN p.amount ELSE 0 END), 0)
           AS paid_amount,
       d.deal_price -
       COALESCE(SUM(CASE WHEN p.status = 'paid' THEN p.amount ELSE 0 END), 0)
           AS remaining_amount
FROM deals d
LEFT JOIN payments p ON d.deal_id = p.deal_id
GROUP BY d.deal_id, d.deal_price
ORDER BY remaining_amount DESC;
