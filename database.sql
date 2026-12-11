CREATE DATABASE IF NOT EXISTS claimsaathi_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE claimsaathi_db;

CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'USER',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS claims (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  policy_number VARCHAR(100) NOT NULL,
  claim_type VARCHAR(50) NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  description TEXT NOT NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'SUBMITTED',
  admin_remark VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_claim_user FOREIGN KEY (user_id) REFERENCES users(id)
);

-- After registering your account, promote it to admin by running:
-- UPDATE users SET role='ADMIN' WHERE email='your-admin-email@example.com';
