--
-- Fichier généré par SQLiteStudio v3.4.13 sur mar. mars 24 09:25:27 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : domains
CREATE TABLE IF NOT EXISTS domains (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT    NOT NULL ON CONFLICT ROLLBACK,
    icon  TEXT    DEFAULT ('{"name": "info", "codePoint": "58172", "fontFamily": "MaterialIcons", "pack": "material"}'),
    color INTEGER DEFAULT (4283215696) 
);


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
    domain_id INTEGER     REFERENCES domains (id) ON DELETE RESTRICT
);


COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
