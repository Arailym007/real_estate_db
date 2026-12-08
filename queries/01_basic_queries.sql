-- 1. Display all properties
SELECT * FROM properties;

-- 2. Display all buyers
SELECT * FROM buyers;

-- 3. Display all active listings
SELECT * FROM listings
WHERE status = 'active';

-- 4. Show agents with their branch IDs
SELECT agent_id, first_name, last_name, branch_id
FROM agents;
