BEGIN;

-- categories
INSERT INTO exam_pm02.categories (id, name, created_at, updated_at)
VALUES 
  ('11111111-1111-1111-1111-111111111111', 'Ноутбуки', now(), now()),
  ('22222222-2222-2222-2222-222222222222', 'Периферия', now(), now()),
  ('33333333-3333-3333-3333-333333333333', 'Мониторы', now(), now());

-- managers
INSERT INTO exam_pm02.managers (id, first_name, last_name, phone, created_at, updated_at)
VALUES 
  ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'О.', 'Петрова', '8-999-111', now(), now()),
  ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'Д.', 'Козлов', '8-999-222', now(), now());

-- customers
INSERT INTO exam_pm02.customers (id, first_name, last_name, email, city, created_at, updated_at)
VALUES 
  ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'А.', 'Иванов', 'ivan@mail.ru', 'Москва', now(), now()),
  ('dddddddd-dddd-dddd-dddd-dddddddddddd', 'Е.', 'Смирнова', 'smir@mail.ru', 'Казань', now(), now()),
  ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'Р.', 'Нуров', 'nur@mail.ru', 'Уфа', now(), now());

-- products
INSERT INTO exam_pm02.products (id, category_id, name, price, created_at, updated_at)
VALUES 
  ('f1ffffff-ffff-ffff-ffff-ffffffffffff', '11111111-1111-1111-1111-111111111111', 'Ноутбук Lenovo', 65000, now(), now()),
  ('f2ffffff-ffff-ffff-ffff-ffffffffffff', '22222222-2222-2222-2222-222222222222', 'Мышь Logitech', 1200, now(), now()),
  ('f3ffffff-ffff-ffff-ffff-ffffffffffff', '33333333-3333-3333-3333-333333333333', 'Монитор Samsung', 24000, now(), now());

-- orders
INSERT INTO exam_pm02.orders (id, customers_id, managers_id, order_date, created_at, updated_at)
VALUES 
  ('a1aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'cccccccc-cccc-cccc-cccc-cccccccccccc', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '2024-03-01', now(), now()),
  ('a2aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'dddddddd-dddd-dddd-dddd-dddddddddddd', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '2024-03-02', now(), now()),
  ('a3aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'cccccccc-cccc-cccc-cccc-cccccccccccc', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '2024-03-03', now(), now()),
  ('a4aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '2024-03-04', now(), now()),
  ('a5aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'dddddddd-dddd-dddd-dddd-dddddddddddd', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '2024-03-05', now(), now()),
  ('a6aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '2024-03-06', now(), now());

-- order_products
INSERT INTO exam_pm02.order_products (orders_id, products_id, product_quantity, product_amount, created_at, updated_at)
VALUES 
  ('a1aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'f1ffffff-ffff-ffff-ffff-ffffffffffff', 1, 65000, now(), now()),
  ('a2aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'f2ffffff-ffff-ffff-ffff-ffffffffffff', 2, 2400, now(), now()),
  ('a3aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'f3ffffff-ffff-ffff-ffff-ffffffffffff', 1, 24000, now(), now()),
  ('a4aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'f2ffffff-ffff-ffff-ffff-ffffffffffff', 3, 3600, now(), now()),
  ('a5aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'f1ffffff-ffff-ffff-ffff-ffffffffffff', 1, 65000, now(), now()),
  ('a6aaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'f3ffffff-ffff-ffff-ffff-ffffffffffff', 1, 24000, now(), now());

END;