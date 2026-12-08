-- 17-КЕЙС: ЖЫЛЖЫМАЙТЫН МҮЛІКТІ БАСҚАРУ ЖҮЙЕСІ
-- Жиі қолданылатын бағандарға арналған қосымша индекстер.
-- Бастапқы және сыртқы кілттер, UNIQUE, CHECK және DEFAULT шектеулері
-- кестелерді бір жерде құру үшін 01_create_tables.sql файлында анықталған.

-- ==========================================
-- ИНДЕКСТЕР
-- ==========================================

CREATE INDEX idx_properties_seller
ON properties(seller_id);

CREATE INDEX idx_listings_agent
ON listings(agent_id);

CREATE INDEX idx_listings_status
ON listings(status);

CREATE INDEX idx_appointments_date
ON viewing_appointments(appointment_date);

CREATE INDEX idx_deals_date
ON deals(deal_date);

CREATE INDEX idx_payments_deal
ON payments(deal_id);
