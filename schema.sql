PRAGMA foreign_keys = ON;

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    age INTEGER
);

CREATE TABLE messages (
    id INTEGER PRIMARY KEY,
    sender_id INTEGER NOT NULL REFERENCES users(id),
    message TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT current_timestamp
);

-- Fictional accounts and posts for the campus board.
INSERT INTO users (username, password, age) VALUES
    ('David', 'soccer', 19),
    ('Jack', 'basketball', 21),
    ('Ashley', 'volleyball', 18);

INSERT INTO messages (sender_id, message, created_at) VALUES
    (2, 'Anyone going to the game?', '2026-11-23 12:10:00'),
    (1, 'See you there!', '2026-11-23 12:25:00'),
    (2, 'Meet by Robert''s Pavilion at three.', '2026-11-23 13:05:00');
