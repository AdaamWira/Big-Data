-- MySQL setup for Data Ingestion practicum
CREATE DATABASE IF NOT EXISTS company;
USE company;
CREATE TABLE IF NOT EXISTS employees (id INT PRIMARY KEY, name VARCHAR(50));
INSERT INTO employees (id, name) VALUES (1, 'Andi'), (2, 'Budi'), (3, 'Citra')
ON DUPLICATE KEY UPDATE name=VALUES(name);
