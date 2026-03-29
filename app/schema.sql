-- Task Management API — Database Schema
-- SQLite dialect (used by default via SQLAlchemy)
-- Run automatically on startup; provided here for reference.

CREATE TABLE IF NOT EXISTS tasks (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    title       VARCHAR(200)    NOT NULL,
    description VARCHAR(1000),
    status      VARCHAR(20)     NOT NULL DEFAULT 'pending'
                                CHECK(status IN ('pending', 'in_progress', 'done')),
    created_at  DATETIME        NOT NULL DEFAULT (CURRENT_TIMESTAMP)
);
