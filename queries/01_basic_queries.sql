-- 1. Барлық жылжымайтын мүлік нысандарын көрсету
SELECT * FROM properties;

-- 2. Барлық сатып алушыларды көрсету
SELECT * FROM buyers;

-- 3. Барлық белсенді хабарландыруларды көрсету
SELECT * FROM listings
WHERE status = 'active';

-- 4. Агенттерді филиал идентификаторларымен көрсету
SELECT agent_id, first_name, last_name, branch_id
FROM agents;
