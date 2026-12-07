CREATE DATABASE IF NOT EXISTS hifriendz_finder
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE hifriendz_finder;

CREATE TABLE IF NOT EXISTS projects (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) NOT NULL,
  description TEXT NULL,
  address VARCHAR(500) NULL,
  source_url VARCHAR(2048) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_projects_name (name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS rooms (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  project_id BIGINT UNSIGNED NOT NULL,
  name VARCHAR(255) NOT NULL,
  room_type VARCHAR(100) NULL,
  rent_amount DECIMAL(12, 2) NULL,
  rent_currency CHAR(3) NULL,
  utilities JSON NULL,
  status VARCHAR(64) NULL,
  address_override VARCHAR(500) NULL,
  source_url VARCHAR(2048) NULL,
  verified_at DATETIME NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_rooms_project_id (project_id),
  INDEX idx_rooms_status (status),
  CONSTRAINT fk_rooms_project
    FOREIGN KEY (project_id) REFERENCES projects (id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS data_sources (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  project_id BIGINT UNSIGNED NULL,
  room_id BIGINT UNSIGNED NULL,
  source_name VARCHAR(255) NULL,
  source_url VARCHAR(2048) NOT NULL,
  captured_at DATETIME NULL,
  verified_at DATETIME NULL,
  notes TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_data_sources_project_id (project_id),
  INDEX idx_data_sources_room_id (room_id),
  CONSTRAINT fk_data_sources_project
    FOREIGN KEY (project_id) REFERENCES projects (id)
    ON DELETE SET NULL,
  CONSTRAINT fk_data_sources_room
    FOREIGN KEY (room_id) REFERENCES rooms (id)
    ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS room_images (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  room_id BIGINT UNSIGNED NOT NULL,
  storage_key VARCHAR(1024) NULL,
  source_url VARCHAR(2048) NULL,
  mime_type VARCHAR(127) NULL,
  file_size_bytes BIGINT UNSIGNED NULL,
  is_primary BOOLEAN NOT NULL DEFAULT FALSE,
  verified_at DATETIME NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_room_images_room_id (room_id),
  CONSTRAINT fk_room_images_room
    FOREIGN KEY (room_id) REFERENCES rooms (id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS image_search_history (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  query_image_key VARCHAR(1024) NULL,
  matched_room_id BIGINT UNSIGNED NULL,
  similarity_score DECIMAL(8, 7) NULL,
  searched_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_image_search_history_searched_at (searched_at),
  INDEX idx_image_search_history_matched_room_id (matched_room_id),
  CONSTRAINT fk_image_search_history_room
    FOREIGN KEY (matched_room_id) REFERENCES rooms (id)
    ON DELETE SET NULL
) ENGINE=InnoDB;
