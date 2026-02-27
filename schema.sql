-- 1. Players: Flexible stats for the LLM
CREATE TABLE IF NOT EXISTS players (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    personality TEXT,
    stats TEXT,       -- JSON: '{"agility": 8}'
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
-- 2. Matches: High-level game state
CREATE TABLE IF NOT EXISTS matches (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    player1_id INTEGER,
    player2_id INTEGER,
    current_score TEXT DEFAULT '0-0',
    status TEXT DEFAULT 'active',
    turn_count INTEGER DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
-- 3. Game Turns: The narrative log
CREATE TABLE IF NOT EXISTS game_turns (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    match_id INTEGER,
    turn_number INTEGER,
    active_player_id INTEGER,

    incoming_ball TEXT, -- "Fast top-spin..."
    player_move TEXT,   -- JSON from Player Agent
    referee_outcome TEXT, -- JSON from Referee Agent

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
