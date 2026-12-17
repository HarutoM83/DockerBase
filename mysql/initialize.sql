CREATE USER IF NOT EXISTS 'data_user'@'localhost' IDENTIFIED BY 'data';
GRANT ALL PRIVILEGES ON * . * TO 'data_user'@'localhost';

CREATE USER IF NOT EXISTS 'data_user'@'%' IDENTIFIED BY 'data';
GRANT ALL PRIVILEGES ON * . * TO 'data_user'@'%';
alter user 'data_user'@'%' identified with mysql_native_password by 'data';

DROP DATABASE IF EXISTS data_master;
CREATE DATABASE IF NOT EXISTS data_master;

use data_master;

CREATE TABLE jobs (
    id INT,
    name VARCHAR(255)
);

CREATE TABLE users (
    id INT,
    name VARCHAR(255),
    level INT,
    job_id INT
);

CREATE TABLE battle_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    result_win BOOLEAN,
    create_date DATE
);

INSERT INTO jobs(id, name) VALUES 
(1, 'knight'),
(2, 'wizard'),
(3, 'thief');

INSERT INTO users(id, name, level, job_id) VALUES
(1, 'abc', 45, 3),
(2, 'def', 21, 1),
(3, 'ghi', 37, 2),
(4, 'jkl', 26, 2),
(5, 'mno', 31, 3),
(6, 'pqr', 19, 1),
(7, 'stu', 42, 1),
(8, 'vwx', 29, 2),
(9, 'yz', 40, 3);

INSERT INTO battle_log (
    user_id, result_win, create_date) 
    VALUES
    (8, TRUE, '2025-01-05'),
    (9, TRUE, '2025-01-05'),
    (6, TRUE, '2025-01-05'),
    (5, TRUE, '2025-01-05'),
    (8, TRUE, '2025-01-05'),
    (3, FALSE, '2025-01-05'),
    (2, FALSE, '2025-01-05'),
    (9, FALSE, '2025-01-05'),
    (1, FALSE, '2025-01-05'),
    (8, TRUE, '2025-01-05'),
    (9, TRUE, '2025-01-05'),
    (6, FALSE, '2025-01-05'),
    (1, FALSE, '2025-01-06'),
    (4, TRUE, '2025-01-06'),
    (2, TRUE, '2025-01-06'),
    (3, TRUE, '2025-01-06'),
    (5, TRUE, '2025-01-06'),
    (7, FALSE, '2025-01-06'),
    (7, TRUE, '2025-01-06'),
    (5, FALSE, '2025-01-06'),
    (2, TRUE, '2025-01-06'),
    (1, TRUE, '2025-01-06'),
    (4, FALSE, '2025-01-06'),
    (6, TRUE, '2025-01-06'),
    (3, TRUE, '2025-01-06'),
    (8, FALSE, '2025-01-06'),
    (7, FALSE, '2025-01-06'),
    (6, FALSE, '2025-01-06'),
    (6, TRUE, '2025-01-06'),
    (1, FALSE, '2025-01-06'),
    (3, TRUE, '2025-01-06'),
    (6, FALSE, '2025-01-06'),
    (7, TRUE, '2025-01-06'),
    (7, TRUE, '2025-01-06'),
    (4, TRUE, '2025-01-06'),
    (2, TRUE, '2025-01-06'),
    (8, TRUE, '2025-01-06'),
    (4, TRUE, '2025-01-06'),
    (8, FALSE, '2025-01-07'),
    (1, TRUE, '2025-01-07'),
    (3, TRUE, '2025-01-07'),
    (3, FALSE, '2025-01-07'),
    (9, FALSE, '2025-01-07'),
    (9, TRUE, '2025-01-07'),
    (5, TRUE, '2025-01-07'),
    (1, FALSE, '2025-01-07'),
    (7, TRUE, '2025-01-07'),
    (3, TRUE, '2025-01-07'),
    (8, TRUE, '2025-01-07'),
    (4, TRUE, '2025-01-07'),
    (2, FALSE, '2025-01-07'),
    (2, TRUE, '2025-01-07'),
    (5, FALSE, '2025-01-07'),
    (9, FALSE, '2025-01-07'),
    (5, TRUE, '2025-01-08'),
    (4, TRUE, '2025-01-08'),
    (6, TRUE, '2025-01-08'),
    (1, TRUE, '2025-01-08'),
    (2, TRUE, '2025-01-08'),
    (7, TRUE, '2025-01-08'),
    (5, TRUE, '2025-01-08'),
    (6, FALSE, '2025-01-08'),
    (5, TRUE, '2025-01-08'),
    (7, TRUE, '2025-01-08'),
    (4, TRUE, '2025-01-08'),
    (2, TRUE, '2025-01-08'),
    (8, TRUE, '2025-01-08'),
    (3, TRUE, '2025-01-08'),
    (9, FALSE, '2025-01-08'),
    (4, TRUE, '2025-01-08'),
    (1, FALSE, '2025-01-08'),
    (9, TRUE, '2025-01-08');

select * from users where id = 5;

select * from users order by level desc limit 3;
 
select create_date, count(id) from battle_log where create_date = '2025-01-05' group by create_date;

select u.id, u.name, u.job_id, j.name from users u left outer join jobs j on u.job_id = j.id order by u.id;

select user_id, count(id) as win_count from battle_log
where result_win = true
group by user_id;

select u.job_id, count(b.id) as win_count from battle_log b
left outer join users u on b.user_id = u.id
where b.result_win = true
group by u.job_id;

select b1.create_date, count(b1.id) as battle_count,
(select count(b2.id) from battle_log b2 where b2.result_win = true and b2.create_date = b1.create_date) as win_count
from battle_log b1
group by b1.create_date;

select level_map,count(id) from(
select
b.id,
case
when u.level between 0 and 9 then 1
when u.level between 10 and 19 then 10
when u.level between 20 and 29 then 20
when u.level between 30 and 39 then 30
when u.level between 40 and 49 then 40
else 0
end as level_map
from battle_log b
left outer join users u on b.user_id = u.id where result_win = true
) as tmp
group by level_map
;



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
    gacha_id INT,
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

DROP TABLE IF EXISTS user_gacha_histories;
CREATE TABLE IF NOT EXISTS user_gacha_histories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    history_id INT,
    gacha_id INT,
    item_id INT,
    user_id INT,
    INDEX idx_user_gacha (user_id, gacha_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);