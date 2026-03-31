INSERT INTO categories (name) SELECT 'Điện thoại' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Điện thoại');
INSERT INTO categories (name) SELECT 'Laptop' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Laptop');
INSERT INTO categories (name) SELECT 'Tablet' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Tablet');
INSERT INTO categories (name) SELECT 'Phụ kiện' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Phụ kiện');

-- Roles
INSERT INTO role (name) SELECT 'ROLE_ADMIN' WHERE NOT EXISTS (SELECT 1 FROM role WHERE name = 'ROLE_ADMIN');
INSERT INTO role (name) SELECT 'ROLE_USER' WHERE NOT EXISTS (SELECT 1 FROM role WHERE name = 'ROLE_USER');


-- admin password: admin123
INSERT INTO account (login_name, password) SELECT 'admin', '$2b$12$QyRvQf69bvbDjODCLI0mReuS.hEIMyGrnuirS3.7cdEoutlJUWyGq' WHERE NOT EXISTS (SELECT 1 FROM account WHERE login_name = 'admin');
-- user1 password: 123456
INSERT INTO account (login_name, password) SELECT 'user1', '$2b$12$jdPdtRJ0Uy4gKLGGQWORZOpsA5gra0dUthvqenosbcKVXLmFQMI6u' WHERE NOT EXISTS (SELECT 1 FROM account WHERE login_name = 'user1');

INSERT INTO products (name, price, image_file_name, category_id) SELECT 'iPhone 15 Pro Max', 9900000, NULL, (SELECT id FROM categories WHERE name='Điện thoại') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='iPhone 15 Pro Max');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Samsung Galaxy S24', 8500000, NULL, (SELECT id FROM categories WHERE name='Điện thoại') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Samsung Galaxy S24');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Xiaomi 14', 6000000, NULL, (SELECT id FROM categories WHERE name='Điện thoại') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Xiaomi 14');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'OPPO Reno 11', 4000000, NULL, (SELECT id FROM categories WHERE name='Điện thoại') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='OPPO Reno 11');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Vivo V29', 3500000, NULL, (SELECT id FROM categories WHERE name='Điện thoại') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Vivo V29');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'MacBook Pro M3', 9999000, NULL, (SELECT id FROM categories WHERE name='Laptop') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='MacBook Pro M3');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Dell XPS 15', 8900000, NULL, (SELECT id FROM categories WHERE name='Laptop') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Dell XPS 15');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Asus ROG Zephyrus G14', 7900000, NULL, (SELECT id FROM categories WHERE name='Laptop') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Asus ROG Zephyrus G14');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Lenovo ThinkPad X1', 7500000, NULL, (SELECT id FROM categories WHERE name='Laptop') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Lenovo ThinkPad X1');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'HP Spectre x360', 6500000, NULL, (SELECT id FROM categories WHERE name='Laptop') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='HP Spectre x360');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'iPad Pro M4', 9500000, NULL, (SELECT id FROM categories WHERE name='Tablet') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='iPad Pro M4');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Samsung Galaxy Tab S9', 8000000, NULL, (SELECT id FROM categories WHERE name='Tablet') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Samsung Galaxy Tab S9');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Tai nghe AirPods Pro 2', 1500000, NULL, (SELECT id FROM categories WHERE name='Phụ kiện') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Tai nghe AirPods Pro 2');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Chuột Logitech MX Master 3', 950000, NULL, (SELECT id FROM categories WHERE name='Phụ kiện') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Chuột Logitech MX Master 3');
INSERT INTO products (name, price, image_file_name, category_id) SELECT 'Bàn phím Keychron K2', 850000, NULL, (SELECT id FROM categories WHERE name='Phụ kiện') WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Bàn phím Keychron K2');
