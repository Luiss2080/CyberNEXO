-- Migration: create_player_achievements_table
-- Base: cybernexo
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `player_achievements` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `achievementId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unlockedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `player_achievements_userId_achievementId_key` (`userId`,`achievementId`),
  KEY `player_achievements_achievementId_fkey` (`achievementId`),
  CONSTRAINT `player_achievements_achievementId_fkey` FOREIGN KEY (`achievementId`) REFERENCES `achievements` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `player_achievements_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
