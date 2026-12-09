-- Шарт бойынша деректерді іріктеу

-- Сатуға қойылған белсенді нысандар
SELECT listing_id, property_id, price, currency, listed_at
FROM listings
WHERE status = 'active'
  AND listing_type = 'sale'
ORDER BY price DESC;

-- Алматы қаласындағы жылжымайтын мүлік мекенжайлары
SELECT property_id, city, district, street, building
FROM property_addresses
WHERE city = 'Алматы'
ORDER BY street;

-- Бағасы 30 миллион теңгеден жоғары хабарландырулар
SELECT listing_id, property_id, price
FROM listings
WHERE price > 30000000
ORDER BY price DESC;
