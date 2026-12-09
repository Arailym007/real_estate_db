-- Негізгі сұраныстар

-- Барлық жылжымайтын мүлік нысандарын шығару
SELECT * FROM properties;

-- Барлық агенттерді шығару
SELECT * FROM agents;

-- Белсенді хабарландыруларды шығару
SELECT * FROM listings
WHERE status = 'active';

-- Деректер базасындағы кестелер тізімі
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
