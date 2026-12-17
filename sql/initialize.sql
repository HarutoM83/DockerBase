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
    item_name VARCHAR(255),
    attack INT DEFAULT 0,
    defense INT DEFAULT 0
);

insert into items (item_id, item_name, attack, defense) values (1, '神レアアイテム', 100, 100);
insert into items (item_id, item_name, attack, defense) values (2, '超レアアイテム', 50, 50);
insert into items (item_id, item_name, attack, defense) values (3, 'レアアイテム', 20, 20);
insert into items (item_id, item_name, attack, defense) values (4, '普通のアイテム', 10, 10);
insert into items (item_id, item_name, attack, defense) values (5, 'ガラクタ', 1, 1);

DROP TABLE IF EXISTS user_items;
CREATE TABLE IF NOT EXISTS user_items (
    user_item_id INT PRIMARY KEY AUTO_INCREMENT, 
    user_id INT NOT NULL,
    item_id INT NOT NULL
);

DROP TABLE IF EXISTS gacha_items;
CREATE TABLE IF NOT EXISTS gacha_items(
    gacha_id INT,
    item_id INT,
    weight INT
);

insert into gacha_items (gacha_id, item_id, weight) values (1, 5, 400);
insert into gacha_items (gacha_id, item_id, weight) values (1, 4, 300);
insert into gacha_items (gacha_id, item_id, weight) values (1, 3, 200);
insert into gacha_items (gacha_id, item_id, weight) values (1, 2, 90);
insert into gacha_items (gacha_id, item_id, weight) values (1, 1, 10);

DROP TABLE IF EXISTS gacha_history;
CREATE TABLE IF NOT EXISTS gacha_history(
    id INT,
    history_id INT,
    gacha_id INT,
    item_id INT
);

DROP TABLE IF EXISTS user_gacha_histories;
CREATE TABLE IF NOT EXISTS user_gacha_histories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    history_id INT,
    gacha_id INT,
    item_id INT,
    user_id INT,
    INDEX idx_user_gacha (user_id, gacha_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

