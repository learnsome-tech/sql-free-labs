-- The fixture database every runnable listing in this course is executed
-- against. It is small on purpose: every result set in the videos fits on one
-- screen, and a learner can hold the whole thing in their head.
--
-- Build it with:  sqlite3 shop.db < fixtures/shop.sql
--
-- Deliberate shapes, because lessons depend on them:
--   * customers 6 (Nadia Rahman has never ordered: outer join demos)
--   * products 10 (two have never been ordered: anti-join demos)
--   * one order belongs to a customer with no items yet (order 1008)
--   * money is stored in whole cents as INTEGER, never as a float
--   * employees is a self-referencing hierarchy for self-join demos

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

CREATE TABLE categories (
  id    INTEGER PRIMARY KEY,
  name  TEXT NOT NULL UNIQUE
);

CREATE TABLE customers (
  id       INTEGER PRIMARY KEY,
  name     TEXT NOT NULL,
  city     TEXT NOT NULL,
  country  TEXT NOT NULL,
  joined   TEXT NOT NULL
);

CREATE TABLE products (
  id           INTEGER PRIMARY KEY,
  name         TEXT NOT NULL,
  category_id  INTEGER NOT NULL REFERENCES categories(id),
  price_cents  INTEGER NOT NULL CHECK (price_cents > 0),
  stock        INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE orders (
  id           INTEGER PRIMARY KEY,
  customer_id  INTEGER NOT NULL REFERENCES customers(id),
  ordered_on   TEXT NOT NULL,
  status       TEXT NOT NULL CHECK (status IN ('paid', 'pending', 'refunded'))
);

CREATE TABLE order_items (
  order_id          INTEGER NOT NULL REFERENCES orders(id),
  product_id        INTEGER NOT NULL REFERENCES products(id),
  quantity          INTEGER NOT NULL CHECK (quantity > 0),
  unit_price_cents  INTEGER NOT NULL,
  PRIMARY KEY (order_id, product_id)
);

CREATE TABLE employees (
  id           INTEGER PRIMARY KEY,
  name         TEXT NOT NULL,
  manager_id   INTEGER REFERENCES employees(id),
  team         TEXT NOT NULL,
  salary_cents INTEGER NOT NULL
);

INSERT INTO categories (id, name) VALUES
  (1, 'Keyboards'),
  (2, 'Mice'),
  (3, 'Monitors'),
  (4, 'Cables');

INSERT INTO customers (id, name, city, country, joined) VALUES
  (1, 'Ada Okafor',    'Lagos',     'NG', '2023-01-14'),
  (2, 'Bruno Silva',   'Lisbon',    'PT', '2023-03-02'),
  (3, 'Chen Wei',      'Singapore', 'SG', '2023-06-19'),
  (4, 'Dita Kovac',    'Zagreb',    'HR', '2024-02-08'),
  (5, 'Eli Hassan',    'Cairo',     'EG', '2024-05-30'),
  (6, 'Nadia Rahman',  'Dhaka',     'BD', '2024-11-11');

INSERT INTO products (id, name, category_id, price_cents, stock) VALUES
  (1,  'Tenkey Keyboard',  1, 8900,  14),
  (2,  'Split Keyboard',   1, 21500,  3),
  (3,  'Silent Mouse',     2, 3450,  42),
  (4,  'Trackball',        2, 6900,   7),
  (5,  'Gaming Mouse',     2, 5200,   0),
  (6,  'Monitor 24 inch',  3, 18900,  9),
  (7,  'Monitor 27 inch',  3, 27900,  5),
  (8,  'USB C Cable',      4, 1200, 130),
  (9,  'HDMI Cable',       4, 1500,  88),
  (10, 'Cable Organiser',  4,  800,  60);

INSERT INTO orders (id, customer_id, ordered_on, status) VALUES
  (1001, 1, '2024-03-01', 'paid'),
  (1002, 1, '2024-03-17', 'paid'),
  (1003, 2, '2024-04-05', 'refunded'),
  (1004, 3, '2024-04-21', 'paid'),
  (1005, 3, '2024-06-02', 'pending'),
  (1006, 4, '2024-07-14', 'paid'),
  (1007, 5, '2024-08-09', 'paid'),
  (1008, 5, '2024-09-23', 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price_cents) VALUES
  (1001, 1, 1, 8900),
  (1001, 3, 2, 3450),
  (1002, 8, 3, 1200),
  (1003, 2, 1, 21500),
  (1004, 6, 1, 18900),
  (1004, 9, 1, 1500),
  (1004, 3, 1, 3450),
  (1005, 7, 2, 27900),
  (1006, 4, 1, 6900),
  (1006, 8, 2, 1200),
  (1007, 1, 2, 8900),
  (1007, 9, 2, 1500),
  (1007, 3, 1, 3450);

INSERT INTO employees (id, name, manager_id, team, salary_cents) VALUES
  (1, 'Rosa Lima',   NULL, 'Leadership', 1450000),
  (2, 'Ken Adeyemi',    1, 'Support',     720000),
  (3, 'Mira Patel',     1, 'Support',     680000),
  (4, 'Tom Byrne',      2, 'Support',     540000),
  (5, 'Sara Okada',     1, 'Warehouse',   610000),
  (6, 'Ivan Petrov',    5, 'Warehouse',   495000);
