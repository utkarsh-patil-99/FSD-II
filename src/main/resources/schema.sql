-- Run this once in MySQL (Workbench or the mysql command line) before starting the app.
CREATE DATABASE IF NOT EXISTS hotel;
USE hotel;

CREATE TABLE IF NOT EXISTS booking (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    mobile    VARCHAR(10)  NOT NULL,
    room_type VARCHAR(20)  NOT NULL,
    nights    INT          NOT NULL,
    guests    INT          NOT NULL,
    breakfast BOOLEAN      NOT NULL,
    booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
