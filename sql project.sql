CREATE DATABASE video_game_sales;
USE video_game_sales;

CREATE TABLE vgsales_raw (
    `Rank` VARCHAR(20),
    `Name` VARCHAR(255),
    `Platform` VARCHAR(50),
    `Year` VARCHAR(20),
    `Genre` VARCHAR(100),
    `Publisher` VARCHAR(255),
    `NA_Sales` VARCHAR(30),
    `EU_Sales` VARCHAR(30),
    `JP_Sales` VARCHAR(30),
    `Other_Sales` VARCHAR(30),
    `Global_Sales` VARCHAR(30)
);


CREATE TABLE games (
    game_id INT AUTO_INCREMENT PRIMARY KEY,
    game_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE platforms (
    platform_id INT AUTO_INCREMENT PRIMARY KEY,
    platform_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    publisher_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE game_sales (
    `Rank` INT PRIMARY KEY,
    game_id INT NOT NULL,
    platform_id INT NOT NULL,
    genre_id INT NOT NULL,
    publisher_id INT NULL,
    release_year SMALLINT NULL,
    na_sales DECIMAL(10,2) NOT NULL,
    eu_sales DECIMAL(10,2) NOT NULL,
    jp_sales DECIMAL(10,2) NOT NULL,
    other_sales DECIMAL(10,2) NOT NULL,
    global_sales DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_sales_game
        FOREIGN KEY (game_id) REFERENCES games(game_id),

    CONSTRAINT fk_sales_platform
        FOREIGN KEY (platform_id) REFERENCES platforms(platform_id),

    CONSTRAINT fk_sales_genre
        FOREIGN KEY (genre_id) REFERENCES genres(genre_id),

    CONSTRAINT fk_sales_publisher
        FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id)
);


INSERT INTO games (game_name)
SELECT DISTINCT TRIM(Name)
FROM vgsales_raw
WHERE Name IS NOT NULL
AND TRIM(Name) <> '';

INSERT INTO platforms (platform_name)
SELECT DISTINCT TRIM(Platform)
FROM vgsales_raw
WHERE Platform IS NOT NULL
AND TRIM(Platform) <> '';

INSERT INTO genres (genre_name)
SELECT DISTINCT TRIM(Genre)
FROM vgsales_raw
WHERE Genre IS NOT NULL
AND TRIM(Genre) <> '';

INSERT INTO publishers (publisher_name)
SELECT DISTINCT TRIM(Publisher)
FROM vgsales_raw
WHERE Publisher IS NOT NULL
AND TRIM(Publisher) <> '';

INSERT INTO game_sales
(`Rank`, game_id, platform_id, genre_id, publisher_id,
release_year, na_sales, eu_sales, jp_sales,
other_sales, global_sales)

SELECT
CAST(r.`Rank` AS UNSIGNED),
g.game_id,
pl.platform_id,
ge.genre_id,
pu.publisher_id,

CASE
    WHEN TRIM(r.`Year`) REGEXP '^[0-9]{4}([.]0)?$'
    THEN CAST(r.`Year` AS UNSIGNED)
    ELSE NULL
END,

CAST(r.NA_Sales AS DECIMAL(10,2)),
CAST(r.EU_Sales AS DECIMAL(10,2)),
CAST(r.JP_Sales AS DECIMAL(10,2)),
CAST(r.Other_Sales AS DECIMAL(10,2)),
CAST(r.Global_Sales AS DECIMAL(10,2))

FROM vgsales_raw r

JOIN games g
ON TRIM(r.`Name`) = g.game_name

JOIN platforms pl
ON TRIM(r.Platform) = pl.platform_name

JOIN genres ge
ON TRIM(r.Genre) = ge.genre_name

LEFT JOIN publishers pu
ON TRIM(r.Publisher) = pu.publisher_name;

SELECT COUNT(*) FROM games;

SELECT COUNT(*) FROM platforms;

SELECT COUNT(*) FROM genres;

SELECT COUNT(*) FROM publishers;

SELECT COUNT(*) FROM game_sales;

DESCRIBE games;

DESCRIBE platforms;

DESCRIBE genres;

DESCRIBE publishers;

DESCRIBE game_sales;

SELECT * FROM games LIMIT 10;

SELECT * FROM platforms LIMIT 10;

SELECT * FROM genres LIMIT 10;

SELECT * FROM publishers LIMIT 10;

SELECT * FROM game_sales LIMIT 10;

SELECT
MIN(Global_Sales) AS Minimum_Sales,
MAX(Global_Sales) AS Maximum_Sales,
AVG(Global_Sales) AS Average_Sales
FROM game_sales;

SELECT
AVG(NA_Sales) AS Average_NA_Sales,
AVG(EU_Sales) AS Average_EU_Sales,
AVG(JP_Sales) AS Average_JP_Sales,
AVG(Other_Sales) AS Average_Other_Sales
FROM game_sales;

SELECT
MIN(release_year) AS First_Release_Year,
MAX(release_year) AS Latest_Release_Year
FROM game_sales;

SELECT
    ge.genre_name,
    COUNT(*) AS total_games
FROM game_sales gs
JOIN genres ge
ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY total_games DESC;

SELECT
    pl.platform_name,
    COUNT(*) AS total_games
FROM game_sales gs
JOIN platforms pl
ON gs.platform_id = pl.platform_id
GROUP BY pl.platform_name
ORDER BY total_games DESC;

SELECT
    pu.publisher_name,
    COUNT(*) AS total_games
FROM game_sales gs
JOIN publishers pu
ON gs.publisher_id = pu.publisher_id
GROUP BY pu.publisher_name
ORDER BY total_games DESC
LIMIT 10;

SELECT
    ge.genre_name,
    SUM(gs.global_sales) AS total_global_sales
FROM game_sales gs
JOIN genres ge
ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY total_global_sales DESC;

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Name` IS NULL OR TRIM(`Name`) = '' THEN 1 ELSE 0 END) AS missing_names,
    SUM(CASE WHEN `Platform` IS NULL OR TRIM(`Platform`) = '' THEN 1 ELSE 0 END) AS missing_platforms,
    SUM(CASE WHEN `Year` IS NULL OR TRIM(`Year`) = '' THEN 1 ELSE 0 END) AS missing_years,
    SUM(CASE WHEN `Genre` IS NULL OR TRIM(`Genre`) = '' THEN 1 ELSE 0 END) AS missing_genres,
    SUM(CASE WHEN `Publisher` IS NULL OR TRIM(`Publisher`) = '' THEN 1 ELSE 0 END) AS missing_publishers
FROM vgsales_raw;

SELECT DISTINCT
    `Year`,
    `Publisher`
FROM vgsales_raw
WHERE
    `Year` IS NULL
    OR `Publisher` IS NULL
    OR TRIM(`Year`) = ''
    OR TRIM(`Publisher`) = ''
LIMIT 20;

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Year` = 'N/A' OR `Year` = 'NULL' THEN 1 ELSE 0 END) AS year_text_missing,
    SUM(CASE WHEN `Publisher` = 'N/A' OR `Publisher` = 'NULL' THEN 1 ELSE 0 END) AS publisher_text_missing
FROM vgsales_raw;

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE
        WHEN TRIM(`Year`) IN ('N/A', 'NULL', '')
        THEN 1 ELSE 0
    END) AS year_text_missing,
    SUM(CASE
        WHEN TRIM(`Publisher`) IN ('N/A', 'NULL', '')
        THEN 1 ELSE 0
    END) AS publisher_text_missing
FROM vgsales_raw;


SELECT
    COUNT(*) AS duplicate_groups,
    COALESCE(SUM(duplicate_count - 1), 0) AS extra_duplicate_rows
FROM (
    SELECT COUNT(*) AS duplicate_count
    FROM vgsales_raw
    GROUP BY
        `Rank`, `Name`, `Platform`, `Year`, `Genre`,
        `Publisher`, `NA_Sales`, `EU_Sales`,
        `JP_Sales`, `Other_Sales`, `Global_Sales`
    HAVING COUNT(*) > 1
) AS duplicates;

DESCRIBE vgsales_raw;

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Name` <> TRIM(`Name`) THEN 1 ELSE 0 END) AS names_with_extra_spaces,
    SUM(CASE WHEN `Platform` <> TRIM(`Platform`) THEN 1 ELSE 0 END) AS platforms_with_extra_spaces,
    SUM(CASE WHEN `Genre` <> TRIM(`Genre`) THEN 1 ELSE 0 END) AS genres_with_extra_spaces,
    SUM(CASE WHEN `Publisher` <> TRIM(`Publisher`) THEN 1 ELSE 0 END) AS publishers_with_extra_spaces
FROM vgsales_raw;

SELECT
    COUNT(*) AS invalid_year_records
FROM vgsales_raw
WHERE TRIM(`Year`) NOT REGEXP '^[0-9]{4}([.]0)?$'
AND TRIM(`Year`) NOT IN ('N/A', 'NULL', '');

SELECT
    SUM(CASE WHEN TRIM(NA_Sales) NOT REGEXP '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END) AS invalid_NA_sales,
    SUM(CASE WHEN TRIM(EU_Sales) NOT REGEXP '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END) AS invalid_EU_sales,
    SUM(CASE WHEN TRIM(JP_Sales) NOT REGEXP '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END) AS invalid_JP_sales,
    SUM(CASE WHEN TRIM(Other_Sales) NOT REGEXP '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END) AS invalid_Other_sales,
    SUM(CASE WHEN TRIM(Global_Sales) NOT REGEXP '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END) AS invalid_Global_sales
FROM vgsales_raw;

SELECT
    gs.`Rank`,
    g.game_name,
    pl.platform_name,
    ge.genre_name,
    pu.publisher_name,
    gs.global_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
LEFT JOIN publishers pu
    ON gs.publisher_id = pu.publisher_id
LIMIT 20;


SELECT
    g.game_name,
    pl.platform_name,
    gs.global_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
ORDER BY gs.global_sales DESC
LIMIT 20;

SELECT
    ge.genre_name,
    COUNT(gs.`Rank`) AS total_games,
    SUM(gs.global_sales) AS total_global_sales,
    AVG(gs.global_sales) AS average_global_sales
FROM game_sales gs
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY total_global_sales DESC;

DELIMITER $$

CREATE FUNCTION sales_category(sales DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE category VARCHAR(20);

    IF sales >= 10 THEN
        SET category = 'High Sales';
    ELSEIF sales >= 1 THEN
        SET category = 'Medium Sales';
    ELSE
        SET category = 'Low Sales';
    END IF;

    RETURN category;
END $$

DELIMITER ;

SELECT
    g.game_name,
    gs.global_sales,
    sales_category(gs.global_sales) AS sales_category
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
ORDER BY gs.global_sales DESC
LIMIT 20;

DELIMITER $$

CREATE PROCEDURE GetGamesByGenre(
    IN input_genre VARCHAR(100)
)
BEGIN
    SELECT
        g.game_name,
        pl.platform_name,
        ge.genre_name,
        gs.global_sales
    FROM game_sales gs
    INNER JOIN games g
        ON gs.game_id = g.game_id
    INNER JOIN platforms pl
        ON gs.platform_id = pl.platform_id
    INNER JOIN genres ge
        ON gs.genre_id = ge.genre_id
    WHERE ge.genre_name = input_genre
    ORDER BY gs.global_sales DESC;
END $$

DELIMITER ;

CALL GetGamesByGenre('Puzzle');

SELECT
    g.game_name,
    pl.platform_name,
    ge.genre_name,
    gs.global_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
ORDER BY gs.global_sales DESC
LIMIT 10;

SELECT
    ge.genre_name,
    COUNT(gs.`Rank`) AS total_games,
    SUM(gs.global_sales) AS total_global_sales
FROM game_sales gs
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY total_global_sales DESC;

SELECT
    pl.platform_name,
    COUNT(gs.`Rank`) AS total_games,
    SUM(gs.global_sales) AS total_global_sales,
    AVG(gs.global_sales) AS average_global_sales
FROM game_sales gs
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
GROUP BY pl.platform_name
ORDER BY total_global_sales DESC
LIMIT 10;

SELECT
    pu.publisher_name,
    COUNT(gs.`Rank`) AS total_games,
    SUM(gs.global_sales) AS total_global_sales
FROM game_sales gs
INNER JOIN publishers pu
    ON gs.publisher_id = pu.publisher_id
GROUP BY pu.publisher_name
ORDER BY total_global_sales DESC
LIMIT 10;

SELECT
    SUM(na_sales) AS North_America_Sales,
    SUM(eu_sales) AS Europe_Sales,
    SUM(jp_sales) AS Japan_Sales,
    SUM(other_sales) AS Other_Regions_Sales,
    SUM(global_sales) AS Total_Global_Sales
FROM game_sales;

SELECT
    release_year,
    COUNT(*) AS total_games,
    SUM(global_sales) AS total_global_sales
FROM game_sales
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY release_year;

SELECT
    g.game_name,
    pl.platform_name,
    gs.na_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
ORDER BY gs.na_sales DESC
LIMIT 10;

SELECT
    g.game_name,
    pl.platform_name,
    gs.eu_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
ORDER BY gs.eu_sales DESC
LIMIT 10;

SELECT
    g.game_name,
    pl.platform_name,
    gs.jp_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
ORDER BY gs.jp_sales DESC
LIMIT 10;

SELECT
    g.game_name,
    pl.platform_name,
    gs.other_sales
FROM game_sales gs
INNER JOIN games g
    ON gs.game_id = g.game_id
INNER JOIN platforms pl
    ON gs.platform_id = pl.platform_id
ORDER BY gs.other_sales DESC
LIMIT 10;

SELECT
    ge.genre_name,
    SUM(gs.na_sales) AS North_America_Sales,
    SUM(gs.eu_sales) AS Europe_Sales,
    SUM(gs.jp_sales) AS Japan_Sales,
    SUM(gs.other_sales) AS Other_Regions_Sales
FROM game_sales gs
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY North_America_Sales DESC;

SELECT
    SUM(na_sales) AS North_America_Sales,
    ROUND(SUM(na_sales) / SUM(global_sales) * 100, 2) AS North_America_Percentage,

    SUM(eu_sales) AS Europe_Sales,
    ROUND(SUM(eu_sales) / SUM(global_sales) * 100, 2) AS Europe_Percentage,

    SUM(jp_sales) AS Japan_Sales,
    ROUND(SUM(jp_sales) / SUM(global_sales) * 100, 2) AS Japan_Percentage,

    SUM(other_sales) AS Other_Regions_Sales,
    ROUND(SUM(other_sales) / SUM(global_sales) * 100, 2) AS Other_Regions_Percentage,

    SUM(global_sales) AS Total_Global_Sales
FROM game_sales;

SELECT
    release_year,
    COUNT(*) AS Number_of_Games,
    ROUND(SUM(global_sales), 2) AS Total_Global_Sales
FROM game_sales
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY release_year;

SELECT
    ge.genre_name,
    COUNT(*) AS Number_of_Games,
    ROUND(AVG(gs.global_sales), 2) AS Average_Global_Sales
FROM game_sales gs
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY Average_Global_Sales DESC;

SELECT
    COUNT(*) AS Total_Games,
    COUNT(DISTINCT game_id) AS Unique_Games,
    COUNT(DISTINCT platform_id) AS Total_Platforms,
    COUNT(DISTINCT genre_id) AS Total_Genres,
    COUNT(DISTINCT publisher_id) AS Total_Publishers,
    ROUND(SUM(global_sales), 2) AS Total_Global_Sales,
    ROUND(AVG(global_sales), 2) AS Average_Global_Sales,
    MAX(global_sales) AS Highest_Game_Sales
FROM game_sales;

SELECT
    ge.genre_name,
    COUNT(*) AS Number_of_Games,
    ROUND(SUM(gs.global_sales), 2) AS Total_Global_Sales
FROM game_sales gs
INNER JOIN genres ge
    ON gs.genre_id = ge.genre_id
GROUP BY ge.genre_name
ORDER BY Total_Global_Sales DESC
LIMIT 5;

