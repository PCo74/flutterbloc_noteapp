--
-- Fichier généré par SQLiteStudio v3.4.13 sur ven. mars 13 09:22:10 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : domains
CREATE TABLE IF NOT EXISTS domains (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT,
    icon  TEXT    DEFAULT ('{"name": "info", "codePoint": "58172", "fontFamily": "MaterialIcons", "pack": "material"}'),
    color INTEGER DEFAULT (428321569658121) 
);


COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
