-- ChineseChess 資料庫結構（與目前程式 Entity 一致）
-- 房號 room_id 是 UUID 前 8 碼字串，型別必須是 VARCHAR(255)，
-- 不可再用舊版的 BIGINT，否則 Hibernate 啟動改表會被外鍵擋下報 incompatible。

CREATE DATABASE IF NOT EXISTS ChineseChess
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE ChineseChess;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT NOT NULL AUTO_INCREMENT,
  username VARCHAR(255) NOT NULL,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(255) DEFAULT NULL,
  created_at DATETIME(6) DEFAULT NULL,
  session_id VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UK_users_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS rooms (
  room_id VARCHAR(255) NOT NULL,
  owner VARCHAR(255) DEFAULT NULL,
  status VARCHAR(255) DEFAULT NULL,
  isai BIT NOT NULL DEFAULT 0,
  ai_difficulty VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS room_players (
  room_id VARCHAR(255) NOT NULL,
  username VARCHAR(255) DEFAULT NULL,
  KEY idx_room_players_room_id (room_id),
  CONSTRAINT FKtk8957queid49orat66h6cckb
    FOREIGN KEY (room_id) REFERENCES rooms (room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS moves (
  id BIGINT NOT NULL AUTO_INCREMENT,
  room_id VARCHAR(255) DEFAULT NULL,
  username VARCHAR(255) DEFAULT NULL,
  start_row INT NOT NULL,
  start_col INT NOT NULL,
  end_row INT NOT NULL,
  end_col INT NOT NULL,
  created_at DATETIME(6) DEFAULT NULL,
  PRIMARY KEY (id),
  KEY idx_moves_room_id (room_id),
  CONSTRAINT fk_moves_room
    FOREIGN KEY (room_id) REFERENCES rooms (room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 既有資料庫修正（room_id 還是舊版 BIGINT 時才需要，先停程式再執行一次）
-- ============================================================
-- ALTER TABLE moves DROP FOREIGN KEY moves_ibfk_1;
-- ALTER TABLE rooms MODIFY COLUMN room_id VARCHAR(255) NOT NULL;
-- ALTER TABLE moves MODIFY COLUMN room_id VARCHAR(255) NULL;
-- ALTER TABLE room_players MODIFY COLUMN room_id VARCHAR(255) NOT NULL;
-- ALTER TABLE moves ADD CONSTRAINT fk_moves_room
--   FOREIGN KEY (room_id) REFERENCES rooms (room_id);
-- ALTER TABLE room_players ADD CONSTRAINT FKtk8957queid49orat66h6cckb
--   FOREIGN KEY (room_id) REFERENCES rooms (room_id);
-- 舊版 users 另有 name 欄位 NOT NULL 無預設值，會擋新玩家註冊，一併放寬：
-- ALTER TABLE users MODIFY COLUMN name VARCHAR(255) NULL;
