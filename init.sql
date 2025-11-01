-- ===========================================
-- SEO Automation Database Initialization
-- ===========================================

-- Создание таблицы integrators (необходима для внешнего ключа)
CREATE TABLE IF NOT EXISTS `integrators` (
    `integratorID` TINYINT(4) NOT NULL AUTO_INCREMENT,
    `integrator_name` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`integratorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Вставка тестовых интеграторов
INSERT INTO `integrators` (`integratorID`, `integrator_name`) VALUES 
(1, 'Default Integrator'),
(2, 'Secondary Integrator');

-- Создание таблицы providers_games
CREATE TABLE `providers_games` (
    `gameID` INT(11) NOT NULL AUTO_INCREMENT,
    `productID` INT(11) NOT NULL DEFAULT '0',
    `integratorID` TINYINT(4) NOT NULL DEFAULT '0',
    `provider_id` INT(11) NOT NULL,
    `game_code` VARCHAR(100) NOT NULL COLLATE 'utf8_general_ci',
    `game_description` TEXT NOT NULL COMMENT 'HTML format desktpion of the game' COLLATE 'utf8_general_ci',
    `game_name` VARCHAR(255) NOT NULL COLLATE 'utf8_general_ci',
    `game_image` VARCHAR(512) NOT NULL COLLATE 'utf8_general_ci',
    `launch_enable` TINYINT(1) NOT NULL DEFAULT '0',
    `reg_date` DATETIME NULL DEFAULT NULL,
    `date-created` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `GGR_pct` DECIMAL(4,2) NOT NULL DEFAULT '0.00' COMMENT '% agreed with provider for specific game',
    `RTP_pct` DECIMAL(4,2) NOT NULL DEFAULT '0.00' COMMENT 'Return to player (RTP) refer to the percentage of prizes that will be returned to a player depending on funds deposited during the game initiall',
    `sync_modified_date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `device` TINYINT(1) NOT NULL DEFAULT '2' COMMENT '0 - desktop, 1 - mobile, 2 - all',
    `vertical` TINYINT(1) NOT NULL DEFAULT '0' COMMENT '0 - horizontal, 1 - vertical',
    `wager` TINYINT(1) NOT NULL DEFAULT '0' COMMENT 'Indicates if wager is enabled (0/1)',
    `bonus` TINYINT(1) NOT NULL DEFAULT '0' COMMENT 'Indicates if bonus mode is available (0/1)',
    `bm` TINYINT(1) NOT NULL DEFAULT '0' COMMENT 'Indicates if BM mode is active (0/1)',
    `demo` TINYINT(1) NOT NULL DEFAULT '0' COMMENT 'Indicates if demo mode is available (0/1)',
    PRIMARY KEY (`gameID`) USING BTREE,
    UNIQUE INDEX `ux_provider_gamecode` (`provider_id`, `game_code`, `integratorID`) USING BTREE,
    INDEX `idx_provider` (`provider_id`) USING BTREE,
    INDEX `sync_modified_date` (`sync_modified_date`) USING BTREE,
    INDEX `productID` (`productID`) USING BTREE,
    INDEX `idx_provider_games_code_integrator` (`game_code`, `integratorID`) USING BTREE,
    INDEX `FK_providers_games_integrators` (`integratorID`) USING BTREE,
    CONSTRAINT `FK_providers_games_integrators` FOREIGN KEY (`integratorID`) REFERENCES `integrators` (`integratorID`) ON UPDATE NO ACTION ON DELETE NO ACTION
) COLLATE='utf8_general_ci' ENGINE=InnoDB AUTO_INCREMENT=1;

-- Создание таблицы providers_games_seo
CREATE TABLE `providers_games_seo` (
    `game_id` INT(11) NOT NULL,
    `lang_code` VARCHAR(5) NOT NULL COLLATE 'utf8mb4_unicode_ci',
    `game_name` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_unicode_ci',
    `game_description` TEXT NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `seo_title` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_unicode_ci',
    `seo_description` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_unicode_ci',
    `seo_keywords` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `seo_slug` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_unicode_ci',
    `h1_title` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_unicode_ci',
    `og_title` VARCHAR(255) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `og_description` VARCHAR(255) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `og_image` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `twitter_title` VARCHAR(255) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `twitter_description` VARCHAR(255) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `twitter_image` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `meta_robots` VARCHAR(50) NULL DEFAULT 'index,follow' COLLATE 'utf8mb4_unicode_ci',
    `canonical_url` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8mb4_unicode_ci',
    `is_active` TINYINT(1) NULL DEFAULT '1',
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`game_id`, `lang_code`) USING BTREE,
    CONSTRAINT `FK_providers_games_seo_providers_games` FOREIGN KEY (`game_id`) REFERENCES `providers_games` (`gameID`) ON UPDATE NO ACTION ON DELETE NO ACTION
) COLLATE='utf8mb4_unicode_ci' ENGINE=InnoDB;

-- Вставка тестовых игр
INSERT INTO `providers_games` (`productID`, `integratorID`, `provider_id`, `game_code`, `game_description`, `game_name`, `game_image`, `launch_enable`, `reg_date`, `GGR_pct`, `RTP_pct`, `device`, `vertical`, `wager`, `bonus`, `bm`, `demo`) VALUES 
(1, 1, 101, 'SLOT001', '<p>Experience the thrill of ancient Egypt with stunning graphics and exciting bonus rounds. Spin the reels and discover hidden treasures!</p>', 'Pharaohs Fortune', 'https://example.com/images/pharaohs-fortune.jpg', 1, NOW(), 5.50, 96.50, 2, 0, 1, 1, 0, 1),
(1, 1, 102, 'SLOT002', '<p>Dive into an underwater adventure with colorful marine life and massive jackpots. Free spins and multipliers await!</p>', 'Oceans Gold', 'https://example.com/images/oceans-gold.jpg', 1, NOW(), 6.00, 95.80, 2, 0, 1, 1, 0, 1),
(1, 1, 103, 'SLOT003', '<p>Travel to the Wild West in this action-packed slot game. Shoot for the stars and win big with expanding wilds!</p>', 'Wild West Bandits', 'https://example.com/images/wild-west.jpg', 1, NOW(), 5.75, 96.20, 2, 0, 1, 1, 1, 1),
(1, 1, 104, 'CARD001', '<p>Classic blackjack with multiple betting options. Play against the dealer and test your strategy skills!</p>', 'Blackjack Royal', 'https://example.com/images/blackjack-royal.jpg', 1, NOW(), 4.50, 99.50, 2, 1, 1, 0, 0, 1),
(1, 1, 105, 'ROUL001', '<p>European roulette with stunning 3D graphics. Place your bets and watch the wheel spin in high definition!</p>', 'Golden Roulette', 'https://example.com/images/golden-roulette.jpg', 1, NOW(), 5.00, 97.30, 2, 1, 1, 0, 0, 1),
(1, 1, 106, 'SLOT004', '<p>Journey through mystical Asian temples filled with lucky symbols. Trigger the progressive jackpot and win huge prizes!</p>', 'Dragons Luck', 'https://example.com/images/dragons-luck.jpg', 1, NOW(), 6.25, 96.00, 2, 0, 1, 1, 0, 1),
(1, 1, 107, 'SLOT005', '<p>Feel the Irish luck with leprechauns, rainbows, and pots of gold. Free spins feature with triple multipliers!</p>', 'Lucky Leprechaun', 'https://example.com/images/lucky-leprechaun.jpg', 1, NOW(), 5.50, 95.90, 2, 0, 1, 1, 1, 1),
(1, 1, 108, 'SLOT006', '<p>Explore outer space and discover cosmic treasures. Alien symbols and galactic bonus rounds await brave explorers!</p>', 'Space Adventure', 'https://example.com/images/space-adventure.jpg', 1, NOW(), 5.80, 96.40, 2, 0, 1, 1, 0, 1),
(1, 1, 109, 'CARD002', '<p>Modern video poker with multiple game variations. Choose your strategy and aim for the Royal Flush!</p>', 'Video Poker Deluxe', 'https://example.com/images/video-poker.jpg', 1, NOW(), 4.00, 98.50, 2, 1, 1, 0, 0, 1),
(1, 1, 110, 'SLOT007', '<p>Step into a magical forest filled with fairies and enchanted creatures. Cascading reels and magical wilds create endless winning possibilities!</p>', 'Enchanted Forest', 'https://example.com/images/enchanted-forest.jpg', 1, NOW(), 5.90, 96.10, 2, 0, 1, 1, 1, 1);

-- Вставка одной SEO записи для примера (первая игра, английский язык)
INSERT INTO `providers_games_seo` (`game_id`, `lang_code`, `game_name`, `game_description`, `seo_title`, `seo_description`, `seo_keywords`, `seo_slug`, `h1_title`, `og_title`, `og_description`, `meta_robots`, `is_active`) VALUES 
(1, 'en', 'Pharaohs Fortune', 'Experience the thrill of ancient Egypt with stunning graphics and exciting bonus rounds.', 'Play Pharaohs Fortune Slot - Win Big with Egyptian Treasures', 'Discover Pharaohs Fortune online slot game with 96.5% RTP, bonus rounds, and free spins. Play now and uncover ancient Egyptian treasures!', 'pharaoh fortune, egyptian slot, online casino, slot game, ancient egypt, casino bonus', 'pharaohs-fortune-slot', 'Pharaohs Fortune - Ancient Egyptian Slot Game', 'Pharaohs Fortune Slot Game', 'Play Pharaohs Fortune and discover Egyptian treasures', 'index,follow', 1);

-- Проверка созданных данных
SELECT 'Integrators created:' as info, COUNT(*) as count FROM integrators;
SELECT 'Games created:' as info, COUNT(*) as count FROM providers_games;
SELECT 'SEO records created:' as info, COUNT(*) as count FROM providers_games_seo;