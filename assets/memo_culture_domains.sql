--
-- Fichier généré par SQLiteStudio v3.4.13 sur mar. janv. 20 10:00:21 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : domains
CREATE TABLE IF NOT EXISTS domains (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, code_point INTEGER DEFAULT (58121));
INSERT INTO domains (id, name, code_point) VALUES (1, 'Film', 0xe39b);
INSERT INTO domains (id, name, code_point) VALUES (2, 'Livre', 0xe0ef);
INSERT INTO domains (id, name, code_point) VALUES (3, 'Musique', 0xe415);
INSERT INTO domains (id, name, code_point) VALUES (4, 'Scène', 0xe389);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
