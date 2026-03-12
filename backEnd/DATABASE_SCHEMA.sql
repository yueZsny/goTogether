-- MySQL 数据库建表脚本（与 prisma/schema.prisma / DATABASE_DESIGN.md 对应）
-- 在 MySQL 中执行本脚本即可创建全部表结构

CREATE TABLE `users` (
  `id`            INT NOT NULL AUTO_INCREMENT,
  `user_name`     VARCHAR(50)  NOT NULL,
  `email`         VARCHAR(100) NOT NULL,
  `phone`         VARCHAR(20)  NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `avatar_url`    VARCHAR(255) NULL,
  `location`      VARCHAR(100) NULL,
  `user_signal`   VARCHAR(255) NULL,
  `status`        INT NOT NULL DEFAULT 0,
  `created_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_email` (`email`),
  KEY `idx_users_location` (`location`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `activities` (
  `id`                  INT NOT NULL AUTO_INCREMENT,
  `creator_id`          INT NOT NULL,
  `title`               VARCHAR(100) NOT NULL,
  `description`         TEXT NOT NULL,
  `type`                VARCHAR(50) NOT NULL,
  `cover_image_url`     VARCHAR(255) NULL,
  `city`                VARCHAR(100) NOT NULL,
  `address`             VARCHAR(255) NOT NULL,
  `is_online`           TINYINT(1) NOT NULL DEFAULT 0,
  `start_time`          DATETIME NOT NULL,
  `end_time`            DATETIME NULL,
  `limit_participants`  TINYINT(1) NOT NULL DEFAULT 0,
  `max_participants`    INT NULL,
  `is_free`             TINYINT(1) NOT NULL DEFAULT 1,
  `price`               DECIMAL(10,2) NULL,
  `status`              INT NOT NULL DEFAULT 1,
  `current_participants` INT NOT NULL DEFAULT 0,
  `created_at`          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_activities_city_start_time` (`city`, `start_time`),
  KEY `idx_activities_type` (`type`),
  KEY `idx_activities_status` (`status`),
  CONSTRAINT `fk_activities_creator` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `activity_registrations` (
  `id`          INT NOT NULL AUTO_INCREMENT,
  `activity_id` INT NOT NULL,
  `user_id`     INT NOT NULL,
  `status`      INT NOT NULL DEFAULT 0,
  `created_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_activity_user` (`activity_id`, `user_id`),
  KEY `idx_registrations_activity` (`activity_id`),
  KEY `idx_registrations_user` (`user_id`),
  CONSTRAINT `fk_registrations_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_registrations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `activity_comments` (
  `id`          INT NOT NULL AUTO_INCREMENT,
  `activity_id` INT NOT NULL,
  `user_id`     INT NOT NULL,
  `content`     TEXT NOT NULL,
  `created_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_comments_activity_created` (`activity_id`, `created_at`),
  CONSTRAINT `fk_comments_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `user_notification_settings` (
  `id`                         INT NOT NULL AUTO_INCREMENT,
  `user_id`                    INT NOT NULL,
  `activity_reminder`          TINYINT(1) NOT NULL DEFAULT 1,
  `new_activity_recommendation` TINYINT(1) NOT NULL DEFAULT 1,
  `comment_reply`              TINYINT(1) NOT NULL DEFAULT 1,
  `created_at`                 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`                 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_notification_user` (`user_id`),
  CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

