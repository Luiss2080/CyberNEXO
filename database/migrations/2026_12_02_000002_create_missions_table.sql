-- Migration: create_missions_table
-- Base: cybernexo
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `missions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `missionType` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `difficulty` int NOT NULL,
  `basePoints` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
