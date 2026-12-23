CREATE DATABASE IF NOT EXISTS demo_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE demo_db;

CREATE TABLE IF NOT EXISTS members (
    member_id    INT AUTO_INCREMENT PRIMARY KEY,
    member_name  VARCHAR(100) NOT NULL,
    member_age   INT NOT NULL CHECK (member_age > 0),
    member_club  VARCHAR(100) NOT NULL,
    member_email VARCHAR(150) NOT NULL UNIQUE,
    joined_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample seed data for your live coding Read/Display demo
INSERT INTO members (member_name, member_age, member_club, member_email) VALUES
('Amina El Fassi', 22, 'DALTONS FC', 'amina@example.com'),
('Youssef Benali', 24, 'Atlas Runners', 'youssef@example.com'),
('Sara Chraibi', 21, 'Youssoufia Coding Club', 'sara@example.com'),
('Karim Tazi', 25, 'DALTONS FC', 'karim@example.com');