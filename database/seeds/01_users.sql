INSERT INTO users (email, name) VALUES
    ('admin@example.com', 'Admin User'),
    ('john@example.com', 'John Doe'),
    ('jane@example.com', 'Jane Smith')
ON CONFLICT (email) DO NOTHING;