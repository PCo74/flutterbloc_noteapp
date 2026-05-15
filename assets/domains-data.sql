--
-- Fichier généré par SQLiteStudio v3.4.13 sur jeu. avr. 23 16:23:31 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : domains
CREATE TABLE domains (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT,
    icon  TEXT    DEFAULT ('{
  "name": "info",
  "codePoint": "58172",
  "fontFamily": "MaterialIcons",
  "pack": "material"
}'),
    color INTEGER DEFAULT (4283215696) 
);

INSERT INTO domains (id, name, icon, color) VALUES (1, 'Film', '{"name":"videocam","codePoint":"59048","fontFamily":"MaterialIcons","pack":"material"}', 4283215696);
INSERT INTO domains (id, name, icon, color) VALUES (2, 'Livre', '{"name":"menu_book","codePoint":"58333","fontFamily":"MaterialIcons","pack":"material"}', 4294940672);
INSERT INTO domains (id, name, icon, color) VALUES (3, 'Musique', '{"name":"queue_music","codePoint":"58620","fontFamily":"MaterialIcons","pack":"material"}', 4294951175);
INSERT INTO domains (id, name, icon, color) VALUES (4, 'Scène', '{"name":"theater_comedy","codePoint":"58964","fontFamily":"MaterialIcons","pack":"material"}', 4293467747);
INSERT INTO domains (id, name, icon, color) VALUES (9, 'Peinture', '{"name":"color_lens","codePoint":"57724","fontFamily":"MaterialIcons","pack":"material"}', 4288423856);
INSERT INTO domains (id, name, icon, color) VALUES (99, 'test "entre guillemets" et l''apostrophe et ''entre'' «utf*8»', '{"name":"question_mark","codePoint":"984405","fontFamily":"MaterialIcons","pack":"material"}', 4278223759);
INSERT INTO domains (id, name, icon, color) VALUES (100, 'autre test', '{"name": "question_mark",
  "codePoint": "984405",
  "fontFamily": "MaterialIcons",
  "pack": "material"
}', 4284513675);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
