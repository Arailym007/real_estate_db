-- 1. Агент бойынша белсенді хабарландырулар саны
SELECT a.agent_id, a.first_name, a.last_name,
       COUNT(l.listing_id) AS active_listings
FROM agents a
LEFT JOIN listings l
       ON l.agent_id = a.agent_id AND l.status = 'active'
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY active_listings DESC;

-- 2. Әр агенттің орташа рейтингі
SELECT a.agent_id, a.first_name, a.last_name,
       ROUND(AVG(r.rating), 2) AS average_rating,
       COUNT(r.review_id) AS review_count
FROM agents a
LEFT JOIN reviews r ON r.agent_id = a.agent_id
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY average_rating DESC NULLS LAST;

-- 3. Төлемдерді мәртебесі бойынша топтау
SELECT status, COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payments
GROUP BY status;

-- 4. Агент бойынша комиссиялардың жалпы сомасы
SELECT a.agent_id, a.first_name, a.last_name,
       SUM(c.commission_amount) AS total_commission
FROM agents a
LEFT JOIN commissions c ON c.agent_id = a.agent_id
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY total_commission DESC NULLS LAST;

-- 5. Нысан сипаттамалары және олардың кездесу жиілігі
SELECT feature_name, COUNT(*) AS feature_count
FROM property_features
GROUP BY feature_name
ORDER BY feature_count DESC, feature_name;
