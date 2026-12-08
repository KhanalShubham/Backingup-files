-- ============================================================================
-- ST4004CMD: Working with Data
-- Schema 2: Nepal Tourism Database (nepal_tourism)
-- Designed for MySQL 8.0 / 8.4 Server & MySQL Workbench
-- Demonstrates 4-table normalized relationships, foreign keys & analytical queries
-- ============================================================================

CREATE DATABASE IF NOT EXISTS nepal_tourism;
USE nepal_tourism;

-- ----------------------------------------------------------------------------
-- 1. Table: provinces (Level 1 Parent Table)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS hotels;
DROP TABLE IF EXISTS trekking_routes;
DROP TABLE IF EXISTS tourist_spots;
DROP TABLE IF EXISTS provinces;

CREATE TABLE provinces (
    province_id INT PRIMARY KEY AUTO_INCREMENT,
    province_name VARCHAR(50) NOT NULL UNIQUE,
    capital_city VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 2. Table: tourist_spots (Level 2 Table - Child of provinces)
-- ----------------------------------------------------------------------------
CREATE TABLE tourist_spots (
    spot_id INT PRIMARY KEY AUTO_INCREMENT,
    spot_name VARCHAR(100) NOT NULL,
    province_id INT NOT NULL,
    category ENUM('Natural', 'Cultural', 'Adventure') NOT NULL,
    elevation_m INT NOT NULL,
    CONSTRAINT fk_spot_province
        FOREIGN KEY (province_id) REFERENCES provinces(province_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 3. Table: trekking_routes (Level 3 Table - Child of tourist_spots)
-- ----------------------------------------------------------------------------
CREATE TABLE trekking_routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    route_name VARCHAR(100) NOT NULL,
    spot_id INT NOT NULL,
    max_altitude_m DECIMAL(6, 1) NOT NULL,
    duration_days INT NOT NULL,
    difficulty_level ENUM('Easy', 'Moderate', 'Challenging', 'Demanding') NOT NULL,
    CONSTRAINT fk_route_spot
        FOREIGN KEY (spot_id) REFERENCES tourist_spots(spot_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 4. Table: hotels (Level 3 Table - Child of tourist_spots)
-- ----------------------------------------------------------------------------
CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100) NOT NULL,
    spot_id INT NOT NULL,
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5),
    price_per_night_npr DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_hotel_spot
        FOREIGN KEY (spot_id) REFERENCES tourist_spots(spot_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 5. Seed Data
-- ----------------------------------------------------------------------------
INSERT INTO provinces (province_name, capital_city) VALUES
('Bagmati Province', 'Hetauda'),
('Gandaki Province', 'Pokhara'),
('Koshi Province', 'Biratnagar');

INSERT INTO tourist_spots (spot_name, province_id, category, elevation_m) VALUES
('Pokhara Lakeside', 2, 'Natural', 822),
('Swayambhunath Stupa', 1, 'Cultural', 1400),
('Namche Bazaar', 3, 'Adventure', 3440),
('Nagarkot', 1, 'Natural', 2175);

INSERT INTO trekking_routes (route_name, spot_id, max_altitude_m, duration_days, difficulty_level) VALUES
('Annapurna Base Camp Trek', 1, 4130.0, 10, 'Moderate'),
('Ghorepani Poon Hill Trek', 1, 3210.0, 5, 'Easy'),
('Everest Base Camp Trek', 3, 5364.0, 14, 'Demanding');

INSERT INTO hotels (hotel_name, spot_id, star_rating, price_per_night_npr) VALUES
('Fishtail Lodge', 1, 4, 18500.00),
('Hotel Barahi', 1, 4, 12000.00),
('Hotel Everest View', 3, 4, 38000.00),
('Club Himalaya', 4, 4, 16000.00);
