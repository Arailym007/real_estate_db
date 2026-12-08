-- 1. Properties with area greater than 80 square meters
SELECT property_id, area_sqm, rooms
FROM properties
WHERE area_sqm > 80;

-- 2. Listings with prices between 30 and 60 million KZT
SELECT listing_id, price, currency, status
FROM listings
WHERE price BETWEEN 30000000 AND 60000000
  AND currency = 'KZT';

-- 3. Buyers from Almaty
SELECT buyer_id, first_name, last_name, city
FROM buyers
WHERE city = 'Алматы';

-- 4. Listings for sale
SELECT listing_id, listing_type, price
FROM listings
WHERE listing_type = 'sale';
