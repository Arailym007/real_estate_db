-- 17-КЕЙС: ЖЫЛЖЫМАЙТЫН МҮЛІКТІ БАСҚАРУ ЖҮЙЕСІ
-- 15 кестеге арналған үлгілік / сынақ деректері.

-- ==========================================
-- СЫНАҚ ДЕРЕКТЕРІ
-- ==========================================

-- ФИЛИАЛДАР
INSERT INTO branches (branch_name, city, address, phone) VALUES
('Main Office', 'Алматы', 'Абая 10', '+77011111111'),
('Astana Branch', 'Астана', 'Достык 15', '+77012222222'),
('Shymkent Branch', 'Шымкент', 'Тауке Хана 20', '+77013333333');

-- САТУШЫЛАР
INSERT INTO sellers
(first_name, last_name, email, phone, city) VALUES
('Алихан', 'Сериков', 'alihan.s@mail.com', '+77021111111', 'Алматы'),
('Айдана', 'Ермекова', 'aidana.s@mail.com', '+77022222222', 'Астана'),
('Данияр', 'Нурланов', 'daniyar.s@mail.com', '+77023333333', 'Шымкент'),
('Мадина', 'Касымова', 'madina.s@mail.com', '+77024444444', 'Алматы'),
('Арман', 'Беков', 'arman.s@mail.com', '+77025555555', 'Астана');

-- САТЫП АЛУШЫЛАР
INSERT INTO buyers
(first_name, last_name, email, phone, city) VALUES
('Аружан', 'Талгатова', 'aruzhan.b@mail.com', '+77031111111', 'Алматы'),
('Нурбек', 'Омаров', 'nurbek.b@mail.com', '+77032222222', 'Астана'),
('Диана', 'Сагындыкова', 'diana.b@mail.com', '+77033333333', 'Шымкент'),
('Ержан', 'Абдуллин', 'erzhan.b@mail.com', '+77034444444', 'Алматы'),
('Сая', 'Муратова', 'saya.b@mail.com', '+77035555555', 'Астана');

-- ЖЫЛЖЫМАЙТЫН МҮЛІК ТҮРЛЕРІ
INSERT INTO property_types (type_name, description) VALUES
('Apartment', 'Квартира'),
('House', 'Частный дом'),
('Commercial', 'Коммерческая недвижимость'),
('Land', 'Земельный участок');

-- АГЕНТТЕР
INSERT INTO agents
(first_name, last_name, email, phone, branch_id, hire_date, salary) VALUES
('Алексей', 'Иванов', 'alex@mail.com', '+77041111111', 1, '2024-01-10', 300000),
('Мария', 'Петрова', 'maria@mail.com', '+77042222222', 1, '2024-03-15', 280000),
('Азамат', 'Сулейменов', 'azamat@mail.com', '+77043333333', 2, '2023-06-20', 350000),
('Алия', 'Нуржанова', 'aliya@mail.com', '+77044444444', 3, '2025-02-01', 270000);

-- ЖЫЛЖЫМАЙТЫН МҮЛІК НЫСАНДАРЫ
INSERT INTO properties
(seller_id, property_type_id, area_sqm, rooms, floor,
 total_floors, construction_year, description) VALUES
(1, 1, 85.00, 3, 5, 9, 2018, 'Современная трехкомнатная квартира'),
(2, 2, 180.00, 5, 1, 1, 2020, 'Большой частный дом'),
(3, 1, 65.00, 2, 7, 12, 2015, 'Двухкомнатная квартира'),
(4, 3, 120.00, 0, 1, 5, 2019, 'Коммерческое помещение'),
(5, 1, 95.00, 4, 8, 12, 2022, 'Четырехкомнатная квартира'),
(1, 4, 500.00, 0, 0, 0, 2024, 'Земельный участок');

-- НЫСАН МЕКЕНЖАЙЛАРЫ
INSERT INTO property_addresses
(property_id, country, region, city, district, street, building, apartment) VALUES
(1, 'Kazakhstan', 'Алматинская область', 'Алматы', 'Бостандыкский', 'Абая', '100', '25'),
(2, 'Kazakhstan', 'Акмолинская область', 'Астана', 'Есильский', 'Мангилик Ел', '15', NULL),
(3, 'Kazakhstan', 'Туркестанская область', 'Шымкент', 'Аль-Фарабийский', 'Рыскулова', '45', '18'),
(4, 'Kazakhstan', 'Алматинская область', 'Алматы', 'Алмалинский', 'Жибек Жолы', '20', '1'),
(5, 'Kazakhstan', 'Акмолинская область', 'Астана', 'Сарыаркинский', 'Сейфуллина', '30', '42'),
(6, 'Kazakhstan', 'Алматинская область', 'Алматы', 'Наурызбайский', 'Карагайлы', '5', NULL);

-- НЫСАН СИПАТТАМАЛАРЫ
INSERT INTO property_features (property_id, feature_name) VALUES
(1, 'Балкон'),
(1, 'Ремонт'),
(1, 'Парковка'),
(2, 'Гараж'),
(2, 'Сад'),
(2, 'Бассейн'),
(3, 'Балкон'),
(3, 'Лифт'),
(4, 'Отдельный вход'),
(4, 'Кондиционер'),
(5, 'Балкон'),
(5, 'Умный дом'),
(6, 'Электричество'),
(6, 'Водоснабжение');

-- ХАБАРЛАНДЫРУЛАР
INSERT INTO listings
(property_id, agent_id, listing_type, price, currency,
 status, listed_at, expires_at) VALUES
(1, 1, 'sale', 45000000, 'KZT', 'active', '2026-01-10', '2027-01-10'),
(2, 2, 'sale', 85000000, 'KZT', 'active', '2026-09-01', '2027-03-01'),
(3, 3, 'sale', 32000000, 'KZT', 'sold', '2026-02-15', '2026-12-15'),
(4, 1, 'rent', 500000, 'KZT', 'active', '2026-03-01', '2027-03-01'),
(5, 2, 'sale', 60000000, 'KZT', 'active', '2026-10-01', '2027-10-01'),
(6, 4, 'sale', 25000000, 'KZT', 'active', '2026-01-01', '2027-01-01');

-- НЫСАНДЫ КӨРУ КЕЗДЕСУЛЕРІ
INSERT INTO viewing_appointments
(listing_id, buyer_id, agent_id, appointment_date, status, notes) VALUES
(1, 1, 1, '2026-12-05 10:00:00', 'scheduled', 'Первый просмотр'),
(2, 2, 2, '2026-12-06 12:00:00', 'scheduled', 'Осмотр дома'),
(3, 3, 3, '2026-03-01 15:00:00', 'completed', 'Покупатель заинтересован'),
(4, 4, 1, '2026-12-07 11:00:00', 'scheduled', 'Просмотр помещения'),
(5, 5, 2, '2026-11-15 14:00:00', 'completed', 'Повторный просмотр');

-- МӘМІЛЕЛЕР
INSERT INTO deals
(listing_id, agent_id, deal_type, deal_date, deal_price, status) VALUES
(3, 3, 'sale', '2026-03-10', 31000000, 'completed'),
(1, 1, 'sale', '2026-11-20', 44000000, 'completed'),
(2, 2, 'sale', '2026-11-25', 83000000, 'completed'),
(4, 1, 'rent', '2026-11-28', 500000, 'pending');

-- МӘМІЛЕ ҚАТЫСУШЫЛАРЫ
INSERT INTO deal_participants
(deal_id, participant_role, seller_id, buyer_id) VALUES
(1, 'seller', 3, NULL),
(1, 'buyer', NULL, 3),
(2, 'seller', 1, NULL),
(2, 'buyer', NULL, 1),
(3, 'seller', 2, NULL),
(3, 'buyer', NULL, 2),
(4, 'seller', 4, NULL),
(4, 'buyer', NULL, 4);

-- ТӨЛЕМДЕР
INSERT INTO payments
(deal_id, amount, payment_date, payment_method, status, transaction_code) VALUES
(1, 31000000, '2026-03-10', 'bank_transfer', 'paid', 'TRX001'),
(2, 44000000, '2026-11-20', 'bank_transfer', 'paid', 'TRX002'),
(3, 83000000, '2026-11-25', 'card', 'paid', 'TRX003'),
(4, 250000, '2026-11-28', 'cash', 'pending', 'TRX004');

-- КОМИССИЯЛАР
INSERT INTO commissions
(deal_id, agent_id, commission_rate, commission_amount, payment_status, paid_date) VALUES
(1, 3, 3.00, 930000, 'paid', '2026-03-15'),
(2, 1, 3.00, 1320000, 'paid', '2026-11-22'),
(3, 2, 2.50, 2075000, 'paid', '2026-11-27'),
(4, 1, 5.00, 25000, 'pending', NULL);

-- ПІКІРЛЕР
INSERT INTO reviews
(buyer_id, agent_id, deal_id, rating, comment, review_date) VALUES
(3, 3, 1, 5, 'Отличная работа агента', '2026-03-15'),
(1, 1, 2, 5, 'Быстро помогли купить квартиру', '2026-11-22'),
(2, 2, 3, 4, 'Хорошее обслуживание', '2026-11-28');
