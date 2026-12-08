-- CASE 17: REAL ESTATE MANAGEMENT SYSTEM
-- Additional indexes for frequently used columns.
-- Primary keys, foreign keys, UNIQUE, CHECK and DEFAULT constraints are
-- already declared inside 01_create_tables.sql to keep table creation together.

-- ==========================================
-- INDEXES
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
