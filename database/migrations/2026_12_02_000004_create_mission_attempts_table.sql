-- Migration: create_mission_attempts_table
-- Base: cybernexo
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `mission_attempts` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `missionId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `score` int NOT NULL,
  `accuracy` double NOT NULL,
  `hintsUsed` int NOT NULL,
  `completedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `mission_attempts_userId_fkey` (`userId`),
  KEY `mission_attempts_missionId_fkey` (`missionId`),
  CONSTRAINT `mission_attempts_missionId_fkey` FOREIGN KEY (`missionId`) REFERENCES `missions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mission_attempts_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
