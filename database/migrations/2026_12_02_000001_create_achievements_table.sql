-- Migration: create_achievements_table
-- Base: cybernexo
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `achievements` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `xpReward` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `achievements_code_key` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
