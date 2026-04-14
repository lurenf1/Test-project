CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert some initial data
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com') ON DUPLICATE KEY UPDATE username=username;
INSERT INTO users (username, email) VALUES ('user1', 'user1@example.com') ON DUPLICATE KEY UPDATE username=username;
