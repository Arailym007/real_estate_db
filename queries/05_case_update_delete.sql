-- CASE, UPDATE және DELETE командалары

-- Нысан ауданына қарай санат беру
SELECT property_id, area_sqm,
       CASE
           WHEN area_sqm < 60 THEN 'Шағын нысан'
           WHEN area_sqm <= 120 THEN 'Орташа нысан'
           ELSE 'Үлкен нысан'
       END AS area_category
FROM properties;

-- Агенттің мәртебесін өзгерту үлгісі
-- Қажет болған жағдайда agent_id мәнін нақтылаңыз.
-- UPDATE agents
-- SET status = 'inactive'
-- WHERE agent_id = 4;

-- Белгілі бір жазбаны жою үлгісі
-- Алдымен байланысқан жазбалардың бар-жоғын тексеріңіз.
-- DELETE FROM reviews
-- WHERE review_id = 3;
