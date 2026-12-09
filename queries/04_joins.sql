-- Бірнеше кестені байланыстыру

-- Нысан, мекенжай және хабарландыру ақпараты
SELECT p.property_id, pt.type_name, pa.city, pa.street,
       p.area_sqm, l.price, l.status
FROM properties p
JOIN property_types pt ON p.property_type_id = pt.property_type_id
JOIN property_addresses pa ON p.property_id = pa.property_id
JOIN listings l ON p.property_id = l.property_id
ORDER BY p.property_id;

-- Агент және оның филиалы
SELECT a.agent_id, a.first_name, a.last_name,
       b.branch_name, b.city
FROM agents a
LEFT JOIN branches b ON a.branch_id = b.branch_id
ORDER BY a.agent_id;

-- Мәміле және төлем ақпараты
SELECT d.deal_id, d.deal_date, d.deal_price,
       p.amount, p.payment_method, p.status AS payment_status
FROM deals d
LEFT JOIN payments p ON d.deal_id = p.deal_id
ORDER BY d.deal_id;
