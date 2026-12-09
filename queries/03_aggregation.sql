-- Топтау және агрегаттық функциялар

-- Әр қаладағы жылжымайтын мүлік саны
SELECT pa.city, COUNT(*) AS property_count
FROM properties p
JOIN property_addresses pa ON p.property_id = pa.property_id
GROUP BY pa.city
ORDER BY property_count DESC;

-- Хабарландыру түрлері бойынша орташа баға
SELECT listing_type, ROUND(AVG(price), 2) AS average_price
FROM listings
GROUP BY listing_type;

-- Агенттердің аяқталған мәмілелер саны
SELECT a.agent_id, a.first_name, a.last_name,
       COUNT(d.deal_id) AS total_deals
FROM agents a
LEFT JOIN deals d
  ON a.agent_id = d.agent_id AND d.status = 'completed'
GROUP BY a.agent_id, a.first_name, a.last_name
ORDER BY total_deals DESC;
