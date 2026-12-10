CREATE USER IF NOT EXISTS 'data_user'@'localhost' IDENTIFIED BY 'data';
GRANT ALL PRIVILEGES ON * . * TO 'data_user'@'localhost';

CREATE USER IF NOT EXISTS 'data_user'@'%' IDENTIFIED BY 'data';
GRANT ALL PRIVILEGES ON * . * TO 'data_user'@'%';
alter user 'data_user'@'%' identified with mysql_native_password by 'data';

DROP DATABASE IF EXISTS main_db;
CREATE DATABASE IF NOT EXISTS main_db;

use main_db;

DROP TABLE IF EXISTS users;
CREATE TABLE IF NOT EXISTS users(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255)
);

DROP TABLE IF EXISTS user_desks;
CREATE TABLE IF NOT EXISTS user_desks (
    user_id INT,
    deck_id INT,
    user_card_id INT
);

DROP TABLE IF EXISTS user_cards;
CREATE TABLE IF NOT EXISTS user_cards(
    id INT,
    user_id INT,
    cards_id INT
);

DROP TABLE IF EXISTS user_characters;
CREATE TABLE IF NOT EXISTS user_characters(
    user_id INT,
    character_id INT,
    level INT
);

DROP TABLE IF EXISTS cards;
CREATE TABLE IF NOT EXISTS cards(
    id INT,
    name VARCHAR(255),
    character_id INT,
    hp INT,
    atk INT,
    def INT
);

DROP TABLE IF EXISTS items;
CREATE TABLE IF NOT EXISTS items(
    item_id INT,
    item_name VARCHAR(255)
);

DROP TABLE IF EXISTS user_items;
CREATE TABLE IF NOT EXISTS user_items (
    user_item_id INT PRIMARY KEY AUTO_INCREMENT, 
    user_id INT NOT NULL,
    item_id INT NOT NULL
);

DROP TABLE IF EXISTS gacha_items;
CREATE TABLE IF NOT EXISTS gacha_items(
    gacha__id INT,
    item_id INT,
    weight INT
);

DROP TABLE IF EXISTS gacha_history;
CREATE TABLE IF NOT EXISTS gacha_history(
    id INT,
    history_id INT,
    gacha_id INT,
    item_id INT
);

