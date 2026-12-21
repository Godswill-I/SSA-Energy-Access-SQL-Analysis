-- =====================================================
-- PROJECT: Energy Access in Sub-Saharan Africa
-- DATABASE: ssa_energy_access
-- PURPOSE: Database and table creation
-- =====================================================


-- -----------------------------------------------------
-- 1. CREATE DATABASE
-- -----------------------------------------------------

CREATE DATABASE IF NOT EXISTS ssa_energy_access;

USE ssa_energy_access;


-- -----------------------------------------------------
-- 2. CREATE COUNTRIES TABLE
-- -----------------------------------------------------

CREATE TABLE IF NOT EXISTS countries (

    country_code CHAR(3) PRIMARY KEY,

    country_name VARCHAR(100) NOT NULL,

    region VARCHAR(100),

    income_group VARCHAR(50)

);


-- -----------------------------------------------------
-- 3. CREATE ELECTRICITY ACCESS TABLE
-- -----------------------------------------------------

CREATE TABLE IF NOT EXISTS electricity_access (

    country_code CHAR(3) NOT NULL,

    year YEAR NOT NULL,

    access_total DECIMAL(5,2),

    access_rural DECIMAL(5,2),

    access_urban DECIMAL(5,2),

    PRIMARY KEY (country_code, year),

    CONSTRAINT fk_electricity_country
        FOREIGN KEY (country_code)
        REFERENCES countries(country_code),

    CONSTRAINT chk_electricity_total
        CHECK (access_total BETWEEN 0 AND 100),

    CONSTRAINT chk_electricity_rural
        CHECK (access_rural BETWEEN 0 AND 100),

    CONSTRAINT chk_electricity_urban
        CHECK (access_urban BETWEEN 0 AND 100)

);


-- -----------------------------------------------------
-- 4. CREATE CLEAN COOKING ACCESS TABLE
-- -----------------------------------------------------

CREATE TABLE IF NOT EXISTS clean_cooking_access (

    country_code CHAR(3) NOT NULL,

    year YEAR NOT NULL,

    access_total DECIMAL(5,2),

    PRIMARY KEY (country_code, year),

    CONSTRAINT fk_clean_cooking_country
        FOREIGN KEY (country_code)
        REFERENCES countries(country_code),

    CONSTRAINT chk_clean_cooking_total
        CHECK (access_total BETWEEN 0 AND 100)

);


-- -----------------------------------------------------
-- 5. VERIFY DATABASE STRUCTURE
-- -----------------------------------------------------

SHOW TABLES;

DESCRIBE countries;

DESCRIBE electricity_access;

DESCRIBE clean_cooking_access;