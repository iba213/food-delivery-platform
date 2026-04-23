CREATE TABLE customers (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50) NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL
);

CREATE TABLE restaurants (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    open BOOLEAN NOT NULL
);

CREATE TABLE restaurant_menu_items (
    id UUID PRIMARY KEY,
    restaurant_id UUID NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    available BOOLEAN NOT NULL,
    CONSTRAINT fk_restaurant_menu_items_restaurant FOREIGN KEY (restaurant_id) REFERENCES restaurants (id)
);

CREATE TABLE drivers (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE orders (
    id UUID PRIMARY KEY,
    customer_id UUID NOT NULL,
    restaurant_id UUID NOT NULL,
    driver_id UUID,
    status VARCHAR(20) NOT NULL,
    total_price NUMERIC(10, 2) NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    payment_method VARCHAR(100) NOT NULL,
    payment_last_four_digits VARCHAR(4) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (id),
    CONSTRAINT fk_orders_restaurant FOREIGN KEY (restaurant_id) REFERENCES restaurants (id),
    CONSTRAINT fk_orders_driver FOREIGN KEY (driver_id) REFERENCES drivers (id)
);

CREATE TABLE order_items (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    menu_item_id UUID NOT NULL,
    quantity INT NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (id)
);

INSERT INTO customers (id, name, email, phone, street, city, province, postal_code) VALUES
('11111111-1111-1111-1111-111111111111', 'Alice Johnson', 'alice@example.com', '514-555-1001', '123 Maple St', 'Montreal', 'Quebec', 'H1A1A1'),
('22222222-2222-2222-2222-222222222222', 'Brian Smith', 'brian@example.com', '514-555-1002', '456 Cedar Ave', 'Longueuil', 'Quebec', 'J4K2T3');

INSERT INTO restaurants (id, name, street, city, province, postal_code, open) VALUES
('33333333-3333-3333-3333-333333333333', 'Pizza Palace', '789 King St', 'Montreal', 'Quebec', 'H2X3Y7', TRUE),
('44444444-4444-4444-4444-444444444444', 'Burger Town', '99 Queen Rd', 'Brossard', 'Quebec', 'J4Y1A2', TRUE);

INSERT INTO restaurant_menu_items (id, restaurant_id, name, price, available) VALUES
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1', '33333333-3333-3333-3333-333333333333', 'Pepperoni Pizza', 18.99, TRUE),
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2', '33333333-3333-3333-3333-333333333333', 'Veggie Pizza', 17.49, TRUE),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1', '44444444-4444-4444-4444-444444444444', 'Classic Burger', 13.99, TRUE),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2', '44444444-4444-4444-4444-444444444444', 'Fries', 4.99, TRUE);

INSERT INTO drivers (id, name, phone, status) VALUES
('55555555-5555-5555-5555-555555555551', 'Diane Courier', '514-555-2001', 'AVAILABLE'),
('55555555-5555-5555-5555-555555555552', 'Ethan Rider', '514-555-2002', 'AVAILABLE'),
('55555555-5555-5555-5555-555555555553', 'Farah Express', '514-555-2003', 'OFFLINE');

INSERT INTO orders (
    id,
    customer_id,
    restaurant_id,
    driver_id,
    status,
    total_price,
    street,
    city,
    province,
    postal_code,
    payment_method,
    payment_last_four_digits
) VALUES (
    '66666666-6666-6666-6666-666666666666',
    '11111111-1111-1111-1111-111111111111',
    '33333333-3333-3333-3333-333333333333',
    '55555555-5555-5555-5555-555555555551',
    'ASSIGNED',
    36.48,
    '123 Maple St',
    'Montreal',
    'Quebec',
    'H1A1A1',
    'VISA',
    '4242'
);

INSERT INTO order_items (id, order_id, menu_item_id, quantity, price) VALUES
('77777777-7777-7777-7777-777777777771', '66666666-6666-6666-6666-666666666666', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1', 1, 18.99),
('77777777-7777-7777-7777-777777777772', '66666666-6666-6666-6666-666666666666', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2', 1, 17.49);
