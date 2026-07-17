-- Schema del database F1 Strategy Engine
-- Progettato per essere popolato tramite FastF1

-- Una riga per ogni Gran Premio disputato
CREATE TABLE IF NOT EXISTS races (
    race_id INTEGER PRIMARY KEY AUTOINCREMENT,
    season INTEGER NOT NULL,
    round INTEGER NOT NULL,
    circuit_name TEXT NOT NULL,
    country TEXT,
    event_date TEXT,
    total_laps INTEGER,
    UNIQUE(season, round)
);

-- Anagrafica piloti (poche info stabili, non cambia a ogni gara)
CREATE TABLE IF NOT EXISTS drivers (
    driver_id INTEGER PRIMARY KEY AUTOINCREMENT,
    driver_code TEXT UNIQUE NOT NULL,   -- es. "VER", "HAM"
    full_name TEXT,
    team TEXT
);

-- Uno "stint" = un tratto di gara con una singola mescola di gomme
CREATE TABLE IF NOT EXISTS stints (
    stint_id INTEGER PRIMARY KEY AUTOINCREMENT,
    race_id INTEGER NOT NULL REFERENCES races(race_id),
    driver_id INTEGER NOT NULL REFERENCES drivers(driver_id),
    stint_number INTEGER NOT NULL,
    compound TEXT,                       -- SOFT / MEDIUM / HARD / INTER / WET
    lap_start INTEGER,
    lap_end INTEGER,
    tyre_age_at_start INTEGER
);

-- Dati per singolo giro, per singolo pilota
CREATE TABLE IF NOT EXISTS laps (
    lap_id INTEGER PRIMARY KEY AUTOINCREMENT,
    race_id INTEGER NOT NULL REFERENCES races(race_id),
    driver_id INTEGER NOT NULL REFERENCES drivers(driver_id),
    stint_id INTEGER REFERENCES stints(stint_id),
    lap_number INTEGER NOT NULL,
    lap_time_seconds REAL,                -- NULL se giro non valido (es. entrata/uscita box)
    tyre_life INTEGER,                    -- eta' gomma in giri in quel momento
    compound TEXT,
    is_pit_lap INTEGER DEFAULT 0,         -- 1 se e' il giro del pit stop
    track_status TEXT,                    -- es. codice regime gara (SC, VSC, bandiera gialla...)
    position INTEGER
);

-- Meteo campionato durante la gara
CREATE TABLE IF NOT EXISTS weather (
    weather_id INTEGER PRIMARY KEY AUTOINCREMENT,
    race_id INTEGER NOT NULL REFERENCES races(race_id),
    lap_number INTEGER,
    air_temp REAL,
    track_temp REAL,
    humidity REAL,
    rainfall INTEGER DEFAULT 0            -- 0/1
);

-- Eventi di gara rilevanti per la strategia (Safety Car, Virtual SC, bandiere rosse)
CREATE TABLE IF NOT EXISTS race_events (
    event_id INTEGER PRIMARY KEY AUTOINCREMENT,
    race_id INTEGER NOT NULL REFERENCES races(race_id),
    lap_number INTEGER,
    event_type TEXT,                       -- 'SC', 'VSC', 'RED_FLAG', 'YELLOW'
    description TEXT
);

-- Indici per velocizzare le query piu' comuni (per gara, per pilota)
CREATE INDEX IF NOT EXISTS idx_laps_race ON laps(race_id);
CREATE INDEX IF NOT EXISTS idx_laps_driver ON laps(driver_id);
CREATE INDEX IF NOT EXISTS idx_stints_race ON stints(race_id);
