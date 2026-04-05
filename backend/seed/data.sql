-- Seed Data for AskDB E-Commerce Database

-- Categories
INSERT INTO categories (name, description) VALUES
('Electronics', 'Smartphones, laptops, tablets, and accessories'),
('Clothing', 'Men and women apparel, shoes, and accessories'),
('Home & Kitchen', 'Furniture, appliances, and kitchen essentials'),
('Books', 'Fiction, non-fiction, technical, and educational books'),
('Sports & Outdoors', 'Fitness equipment, outdoor gear, and sportswear'),
('Beauty & Health', 'Skincare, makeup, supplements, and wellness products'),
('Toys & Games', 'Board games, puzzles, action figures, and educational toys'),
('Automotive', 'Car accessories, tools, and maintenance products');

-- Products (50 products across categories)
INSERT INTO products (name, description, price, stock_quantity, category_id, created_at) VALUES
-- Electronics (1)
('iPhone 15 Pro', '256GB, Titanium finish, A17 Pro chip', 999.99, 150, 1, '2024-01-15'),
('Samsung Galaxy S24', '128GB, Phantom Black, Snapdragon 8 Gen 3', 849.99, 200, 1, '2024-02-01'),
('MacBook Air M3', '13-inch, 8GB RAM, 256GB SSD', 1099.00, 75, 1, '2024-03-10'),
('Sony WH-1000XM5', 'Wireless noise-cancelling headphones', 349.99, 300, 1, '2024-01-20'),
('iPad Air', '10.9-inch, M2 chip, 64GB', 599.00, 120, 1, '2024-04-05'),
('AirPods Pro 2', 'Active noise cancellation, USB-C', 249.99, 500, 1, '2024-02-14'),
-- Clothing (2)
('Nike Air Max 90', 'Classic running shoes, multiple colors', 129.99, 400, 2, '2024-01-10'),
('Levi''s 501 Original Jeans', 'Straight fit, dark wash denim', 69.99, 350, 2, '2024-02-20'),
('North Face Puffer Jacket', 'Insulated winter jacket, waterproof', 199.99, 180, 2, '2024-03-01'),
('Adidas Ultraboost 23', 'Premium running shoes with Boost sole', 189.99, 250, 2, '2024-01-25'),
('Columbia Fleece Pullover', 'Lightweight micro-fleece, half-zip', 49.99, 600, 2, '2024-04-10'),
('Under Armour Training Tee', 'Moisture-wicking performance fabric', 34.99, 800, 2, '2024-02-05'),
-- Home & Kitchen (3)
('Instant Pot Duo 7-in-1', '6 quart electric pressure cooker', 89.99, 220, 3, '2024-01-05'),
('Dyson V15 Detect', 'Cordless vacuum with laser dust detection', 749.99, 60, 3, '2024-03-15'),
('KitchenAid Stand Mixer', '5-quart, tilt-head, 10 speeds', 379.99, 90, 3, '2024-02-28'),
('Ninja Blender Pro', '1100-watt, 72oz pitcher', 99.99, 300, 3, '2024-04-01'),
('Cuisinart Coffee Maker', '14-cup programmable, stainless steel', 79.99, 250, 3, '2024-01-18'),
('iRobot Roomba i7', 'Smart robot vacuum with mapping', 449.99, 100, 3, '2024-03-20'),
-- Books (4)
('Atomic Habits', 'James Clear - Build good habits, break bad ones', 16.99, 1000, 4, '2024-01-01'),
('The Pragmatic Programmer', 'Hunt & Thomas - Software craftsmanship classic', 49.99, 200, 4, '2024-02-10'),
('Dune', 'Frank Herbert - Sci-fi epic novel', 14.99, 500, 4, '2024-03-05'),
('Clean Code', 'Robert C. Martin - Writing maintainable code', 39.99, 300, 4, '2024-01-22'),
('Project Hail Mary', 'Andy Weir - Space adventure novel', 15.99, 450, 4, '2024-04-08'),
('Designing Data-Intensive Apps', 'Martin Kleppmann - Distributed systems guide', 44.99, 180, 4, '2024-02-15'),
-- Sports & Outdoors (5)
('Yeti Rambler 30oz', 'Insulated stainless steel tumbler', 38.00, 700, 5, '2024-01-12'),
('Fitbit Charge 6', 'Advanced fitness and health tracker', 149.99, 350, 5, '2024-03-08'),
('Coleman 4-Person Tent', 'Weatherproof dome tent with rainfly', 89.99, 150, 5, '2024-02-22'),
('Hydro Flask 32oz', 'Wide mouth insulated water bottle', 44.95, 600, 5, '2024-04-02'),
('Yoga Mat Premium', 'Extra thick, non-slip, eco-friendly', 29.99, 400, 5, '2024-01-30'),
('Resistance Bands Set', '5 levels, latex-free, with carry bag', 24.99, 550, 5, '2024-03-12'),
-- Beauty & Health (6)
('CeraVe Moisturizing Cream', '16oz, for dry to very dry skin', 18.99, 900, 6, '2024-01-08'),
('Vitamin D3 5000 IU', '360 softgels, immune support', 14.99, 1200, 6, '2024-02-18'),
('Ordinary Niacinamide Serum', '10% + Zinc 1%, pore minimizer', 12.99, 800, 6, '2024-03-25'),
('Oral-B iO Series 9', 'Smart electric toothbrush with AI', 299.99, 150, 6, '2024-04-12'),
('Neutrogena Sunscreen SPF 70', 'Ultra sheer dry-touch, 3oz', 11.99, 1000, 6, '2024-01-15'),
('Fish Oil Omega-3', '120 capsules, EPA/DHA supplement', 19.99, 700, 6, '2024-02-25'),
-- Toys & Games (7)
('LEGO Star Wars Millennium Falcon', '1351 pieces, ages 9+', 169.99, 120, 7, '2024-01-20'),
('Settlers of Catan', 'Strategy board game, 3-4 players', 44.99, 300, 7, '2024-03-01'),
('Nintendo Switch Pro Controller', 'Wireless, long battery life', 69.99, 250, 7, '2024-02-08'),
('Rubik''s Cube 3x3', 'Original speed cube, smooth turning', 12.99, 800, 7, '2024-04-05'),
('Ticket to Ride', 'Cross-country train adventure board game', 39.99, 280, 7, '2024-01-28'),
('Play-Doh 36-Pack', 'Assorted colors, non-toxic', 19.99, 500, 7, '2024-03-15'),
-- Automotive (8)
('Armor All Car Wash Kit', 'Complete exterior cleaning bundle', 29.99, 400, 8, '2024-01-10'),
('Michelin Wiper Blades', '22-inch, all-weather, pair', 34.99, 600, 8, '2024-02-20'),
('NOCO Boost Plus Jump Starter', '1000 amp, lithium portable', 99.99, 200, 8, '2024-03-10'),
('Chemical Guys Butter Wet Wax', '16oz, deep gloss car wax', 19.99, 450, 8, '2024-04-01'),
('Anker Car Charger', 'USB-C 50W, dual port fast charger', 15.99, 700, 8, '2024-01-25'),
('Dash Cam 4K', 'Front and rear, night vision, GPS', 129.99, 180, 8, '2024-02-14');

-- Customers (100 customers)
INSERT INTO customers (first_name, last_name, email, city, state, joined_at) VALUES
('James', 'Wilson', 'james.wilson@email.com', 'New York', 'NY', '2023-06-15'),
('Sarah', 'Johnson', 'sarah.j@email.com', 'Los Angeles', 'CA', '2023-07-20'),
('Michael', 'Brown', 'mbrown@email.com', 'Chicago', 'IL', '2023-08-10'),
('Emily', 'Davis', 'emily.d@email.com', 'Houston', 'TX', '2023-09-05'),
('David', 'Martinez', 'dmartinez@email.com', 'Phoenix', 'AZ', '2023-10-12'),
('Jessica', 'Anderson', 'janderson@email.com', 'Philadelphia', 'PA', '2023-11-01'),
('Robert', 'Taylor', 'rtaylor@email.com', 'San Antonio', 'TX', '2023-12-08'),
('Ashley', 'Thomas', 'athomas@email.com', 'San Diego', 'CA', '2024-01-03'),
('Daniel', 'Garcia', 'dgarcia@email.com', 'Dallas', 'TX', '2023-06-25'),
('Amanda', 'Rodriguez', 'arodriguez@email.com', 'San Jose', 'CA', '2023-07-30'),
('Christopher', 'Lee', 'clee@email.com', 'Austin', 'TX', '2023-08-18'),
('Stephanie', 'White', 'swhite@email.com', 'Jacksonville', 'FL', '2023-09-14'),
('Matthew', 'Harris', 'mharris@email.com', 'Fort Worth', 'TX', '2023-10-22'),
('Jennifer', 'Clark', 'jclark@email.com', 'Columbus', 'OH', '2023-11-09'),
('Andrew', 'Lewis', 'alewis@email.com', 'Charlotte', 'NC', '2023-12-16'),
('Nicole', 'Robinson', 'nrobinson@email.com', 'San Francisco', 'CA', '2024-01-10'),
('Joshua', 'Walker', 'jwalker@email.com', 'Indianapolis', 'IN', '2023-06-30'),
('Megan', 'Young', 'myoung@email.com', 'Seattle', 'WA', '2023-07-15'),
('Ryan', 'Allen', 'rallen@email.com', 'Denver', 'CO', '2023-08-25'),
('Lauren', 'King', 'lking@email.com', 'Washington', 'DC', '2023-09-20'),
('Brandon', 'Wright', 'bwright@email.com', 'Nashville', 'TN', '2023-10-05'),
('Rachel', 'Scott', 'rscott@email.com', 'Oklahoma City', 'OK', '2023-11-18'),
('Kevin', 'Torres', 'ktorres@email.com', 'El Paso', 'TX', '2023-12-03'),
('Samantha', 'Nguyen', 'snguyen@email.com', 'Boston', 'MA', '2024-01-15'),
('Justin', 'Hill', 'jhill@email.com', 'Portland', 'OR', '2023-07-05'),
('Heather', 'Flores', 'hflores@email.com', 'Las Vegas', 'NV', '2023-08-12'),
('Tyler', 'Green', 'tgreen@email.com', 'Memphis', 'TN', '2023-09-28'),
('Brittany', 'Adams', 'badams@email.com', 'Louisville', 'KY', '2023-10-15'),
('Jacob', 'Nelson', 'jnelson@email.com', 'Baltimore', 'MD', '2023-11-22'),
('Kayla', 'Baker', 'kbaker@email.com', 'Milwaukee', 'WI', '2023-12-10'),
('Nathan', 'Gonzalez', 'ngonzalez@email.com', 'Albuquerque', 'NM', '2024-01-08'),
('Christina', 'Mitchell', 'cmitchell@email.com', 'Tucson', 'AZ', '2023-07-18'),
('Sean', 'Perez', 'sperez@email.com', 'Fresno', 'CA', '2023-08-05'),
('Melissa', 'Roberts', 'mroberts@email.com', 'Sacramento', 'CA', '2023-09-12'),
('Patrick', 'Turner', 'pturner@email.com', 'Mesa', 'AZ', '2023-10-28'),
('Amber', 'Phillips', 'aphillips@email.com', 'Kansas City', 'MO', '2023-11-05'),
('Kyle', 'Campbell', 'kcampbell@email.com', 'Atlanta', 'GA', '2023-12-20'),
('Laura', 'Parker', 'lparker@email.com', 'Omaha', 'NE', '2024-01-12'),
('Eric', 'Evans', 'eevans@email.com', 'Colorado Springs', 'CO', '2023-07-25'),
('Kimberly', 'Edwards', 'kedwards@email.com', 'Raleigh', 'NC', '2023-08-30'),
('Aaron', 'Collins', 'acollins@email.com', 'Long Beach', 'CA', '2023-09-08'),
('Danielle', 'Stewart', 'dstewart@email.com', 'Virginia Beach', 'VA', '2023-10-18'),
('Adam', 'Sanchez', 'asanchez@email.com', 'Oakland', 'CA', '2023-11-25'),
('Rebecca', 'Morris', 'rmorris@email.com', 'Minneapolis', 'MN', '2023-12-14'),
('Jason', 'Rogers', 'jrogers@email.com', 'Tampa', 'FL', '2024-01-06'),
('Michelle', 'Reed', 'mreed@email.com', 'New Orleans', 'LA', '2023-07-10'),
('Benjamin', 'Cook', 'bcook@email.com', 'Cleveland', 'OH', '2023-08-20'),
('Tiffany', 'Morgan', 'tmorgan@email.com', 'Honolulu', 'HI', '2023-09-18'),
('Jonathan', 'Bell', 'jbell@email.com', 'Anaheim', 'CA', '2023-10-08'),
('Vanessa', 'Murphy', 'vmurphy@email.com', 'Aurora', 'CO', '2023-11-15'),
('Mark', 'Bailey', 'mbailey@email.com', 'Santa Ana', 'CA', '2023-12-05'),
('Courtney', 'Rivera', 'crivera@email.com', 'St. Louis', 'MO', '2024-01-18'),
('Gregory', 'Cooper', 'gcooper@email.com', 'Pittsburgh', 'PA', '2023-07-22'),
('Angela', 'Richardson', 'arichardson@email.com', 'Cincinnati', 'OH', '2023-08-15'),
('Derek', 'Cox', 'dcox@email.com', 'Irvine', 'CA', '2023-09-25'),
('Shannon', 'Howard', 'showard@email.com', 'Orlando', 'FL', '2023-10-30'),
('Marcus', 'Ward', 'mward@email.com', 'Newark', 'NJ', '2023-11-08'),
('Lindsey', 'Peterson', 'lpeterson@email.com', 'Chula Vista', 'CA', '2023-12-18'),
('Timothy', 'Gray', 'tgray@email.com', 'Buffalo', 'NY', '2024-01-22'),
('Crystal', 'Ramirez', 'cramirez@email.com', 'Chandler', 'AZ', '2023-07-28'),
('Zachary', 'James', 'zjames@email.com', 'Scottsdale', 'AZ', '2023-08-08'),
('Natalie', 'Watson', 'nwatson@email.com', 'Madison', 'WI', '2023-09-15'),
('Travis', 'Brooks', 'tbrooks@email.com', 'Boise', 'ID', '2023-10-20'),
('Sara', 'Kelly', 'skelly@email.com', 'Richmond', 'VA', '2023-11-28'),
('Cody', 'Sanders', 'csanders@email.com', 'Spokane', 'WA', '2023-12-08'),
('Hannah', 'Price', 'hprice@email.com', 'Tacoma', 'WA', '2024-01-25'),
('Dustin', 'Bennett', 'dbennett@email.com', 'Modesto', 'CA', '2023-07-12'),
('Erica', 'Wood', 'ewood@email.com', 'Des Moines', 'IA', '2023-08-22'),
('Brett', 'Barnes', 'bbarnes@email.com', 'Laredo', 'TX', '2023-09-30'),
('Holly', 'Ross', 'hross@email.com', 'Fontana', 'CA', '2023-10-12'),
('Wesley', 'Henderson', 'whenderson@email.com', 'Moreno Valley', 'CA', '2023-11-20'),
('Jenna', 'Coleman', 'jcoleman@email.com', 'Glendale', 'AZ', '2023-12-15'),
('Chad', 'Jenkins', 'cjenkins@email.com', 'Huntington Beach', 'CA', '2024-01-28'),
('Monica', 'Perry', 'mperry@email.com', 'Salt Lake City', 'UT', '2023-07-08'),
('Troy', 'Powell', 'tpowell@email.com', 'Tallahassee', 'FL', '2023-08-18'),
('Alyssa', 'Long', 'along@email.com', 'Knoxville', 'TN', '2023-09-22'),
('Craig', 'Patterson', 'cpatterson@email.com', 'Bakersfield', 'CA', '2023-10-25'),
('Diana', 'Hughes', 'dhughes@email.com', 'Wichita', 'KS', '2023-11-10'),
('Derek', 'Flores', 'dflores2@email.com', 'Lexington', 'KY', '2023-12-22'),
('Alicia', 'Washington', 'awashington@email.com', 'Anchorage', 'AK', '2024-01-30'),
('Ian', 'Butler', 'ibutler@email.com', 'Durham', 'NC', '2023-07-15'),
('Tara', 'Simmons', 'tsimmons@email.com', 'St. Paul', 'MN', '2023-08-28'),
('Carlos', 'Foster', 'cfoster@email.com', 'Norman', 'OK', '2023-09-08'),
('Leah', 'Gonzales', 'lgonzales@email.com', 'Lubbock', 'TX', '2023-10-18'),
('Victor', 'Bryant', 'vbryant@email.com', 'Gilbert', 'AZ', '2023-11-30'),
('Brooke', 'Alexander', 'balexander@email.com', 'Chesapeake', 'VA', '2023-12-10'),
('Philip', 'Russell', 'prussell@email.com', 'North Las Vegas', 'NV', '2024-02-01'),
('Amy', 'Griffin', 'agriffin@email.com', 'Irving', 'TX', '2023-07-20'),
('Lance', 'Diaz', 'ldiaz@email.com', 'Fremont', 'CA', '2023-08-10'),
('Catherine', 'Hayes', 'chayes@email.com', 'Garland', 'TX', '2023-09-18'),
('Raymond', 'Myers', 'rmyers@email.com', 'Plano', 'TX', '2023-10-28'),
('Jillian', 'Ford', 'jford@email.com', 'Henderson', 'NV', '2023-11-14'),
('Douglas', 'Hamilton', 'dhamilton@email.com', 'Hialeah', 'FL', '2023-12-28'),
('Lindsay', 'Graham', 'lgraham@email.com', 'Stockton', 'CA', '2024-02-05'),
('Oscar', 'Sullivan', 'osullivan@email.com', 'Amarillo', 'TX', '2023-07-30'),
('Paige', 'Wallace', 'pwallace@email.com', 'Sioux Falls', 'SD', '2023-08-15'),
('Russell', 'Woods', 'rwoods@email.com', 'Brownsville', 'TX', '2023-09-28'),
('Gabrielle', 'Cole', 'gcole@email.com', 'Frisco', 'TX', '2023-10-08'),
('Martin', 'West', 'mwest@email.com', 'Baton Rouge', 'LA', '2023-11-22'),
('Dana', 'Jordan', 'djordan@email.com', 'Providence', 'RI', '2024-01-02');

-- Orders (500 orders across various dates and statuses)
-- Using a generate_series approach for realistic data
DO $$
DECLARE
    i INTEGER;
    cust_id INTEGER;
    ord_date TIMESTAMP;
    ord_status VARCHAR(20);
    ord_total DECIMAL(10,2);
    statuses TEXT[] := ARRAY['pending', 'processing', 'shipped', 'delivered', 'cancelled'];
BEGIN
    FOR i IN 1..500 LOOP
        cust_id := (i % 100) + 1;
        ord_date := '2024-01-01'::TIMESTAMP + (random() * 365 * INTERVAL '1 day');
        ord_status := statuses[1 + floor(random() * 5)::int];
        ord_total := 0;

        INSERT INTO orders (customer_id, order_date, status, total_amount)
        VALUES (cust_id, ord_date, ord_status, ord_total);
    END LOOP;
END $$;

-- Order Items (1-4 items per order)
DO $$
DECLARE
    ord_id INTEGER;
    num_items INTEGER;
    j INTEGER;
    prod_id INTEGER;
    qty INTEGER;
    price DECIMAL(10,2);
    ord_total DECIMAL(10,2);
BEGIN
    FOR ord_id IN 1..500 LOOP
        num_items := 1 + floor(random() * 4)::int;
        ord_total := 0;

        FOR j IN 1..num_items LOOP
            prod_id := 1 + floor(random() * 50)::int;
            qty := 1 + floor(random() * 3)::int;

            SELECT p.price INTO price FROM products p WHERE p.id = prod_id;

            INSERT INTO order_items (order_id, product_id, quantity, unit_price)
            VALUES (ord_id, prod_id, qty, price);

            ord_total := ord_total + (qty * price);
        END LOOP;

        UPDATE orders SET total_amount = ord_total WHERE id = ord_id;
    END LOOP;
END $$;

-- Reviews (~200 reviews)
DO $$
DECLARE
    i INTEGER;
    prod_id INTEGER;
    cust_id INTEGER;
    rat INTEGER;
    comments TEXT[] := ARRAY[
        'Great product, exactly what I needed!',
        'Good quality for the price.',
        'Arrived on time, works perfectly.',
        'Decent but could be better.',
        'Not what I expected, returning it.',
        'Absolutely love this! Highly recommend.',
        'Solid purchase, no complaints.',
        'Works as described, happy with it.',
        'Average quality, nothing special.',
        'Excellent value for money!',
        'Perfect gift for my family.',
        'The build quality is outstanding.',
        'A bit overpriced but still good.',
        'Fast shipping, great packaging.',
        'Would definitely buy again!'
    ];
    rev_date TIMESTAMP;
BEGIN
    FOR i IN 1..200 LOOP
        prod_id := 1 + floor(random() * 50)::int;
        cust_id := 1 + floor(random() * 100)::int;
        rat := 1 + floor(random() * 5)::int;
        rev_date := '2024-01-01'::TIMESTAMP + (random() * 365 * INTERVAL '1 day');

        INSERT INTO reviews (product_id, customer_id, rating, comment, created_at)
        VALUES (prod_id, cust_id, rat, comments[1 + floor(random() * 15)::int], rev_date)
        ON CONFLICT DO NOTHING;
    END LOOP;
END $$;
