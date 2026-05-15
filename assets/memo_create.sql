--
-- Fichier généré par SQLiteStudio v3.4.13 sur ven. mars 13 10:08:54 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : memos
CREATE TABLE IF NOT EXISTS memos (
    id        INTEGER     PRIMARY KEY AUTOINCREMENT,
    title     TEXT,
    author    TEXT,
    release   INTEGER (4),
    content   TEXT,
    link      TEXT,
    rating    INTEGER     DEFAULT (0) 
                          CHECK (rating >= 0 AND 
                                 rating <= 3),
    domain_id INTEGER     REFERENCES domains (id) 
);


COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
