-- ============================================================================
-- schema.sql - database structure and required test users
-- Import it in phpMyAdmin (Import tab) or with:
--   mysql -u nome.cognome -p nome_database < db/schema.sql
-- At the end of the project, export db/dump.sql (structure + data) to submit.
-- ============================================================================

SET NAMES utf8mb4;

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
    `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `username`      VARCHAR(50)  NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `role`          ENUM('admin', 'user') NOT NULL DEFAULT 'user',
    `created_at`    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_user_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Users required by the exam rules: admin/admin and user/user.
-- Hashes generated with PHP password_hash(); verify them with password_verify().
INSERT INTO `user` (`username`, `password_hash`, `role`) VALUES
    ('admin', '$2y$10$72nqK3NMnWHDfwF0lcR7MO7V4jFpBERWk9Zn344StsS64zfPZ7sme', 'admin'),
    ('user',  '$2y$10$lPwDgBjdXadVrogbnWRozOSdpg2gA2LSbL6DO/xkGblxXKDOiMJ9i', 'user');

-- Add here the tables of the site (in English, singular, snake_case), e.g.:
-- CREATE TABLE `event` ( ... `user_id` INT UNSIGNED NOT NULL,
--     FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ) ENGINE=InnoDB ...;
