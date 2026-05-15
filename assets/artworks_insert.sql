--
-- Fichier généré par SQLiteStudio v3.4.13 sur ven. janv. 2 11:44:43 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : domains
CREATE TABLE IF NOT EXISTS domains (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT);
INSERT INTO domains (id, name) VALUES (1, 'Film');
INSERT INTO domains (id, name) VALUES (2, 'Livre');
INSERT INTO domains (id, name) VALUES (3, 'Musique');

-- Tableau : notes
CREATE TABLE IF NOT EXISTS notes (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, author TEXT, release INTEGER (4), content TEXT, link TEXT, domain_id INTEGER REFERENCES domains (id));
INSERT INTO notes (id, title, author, release, content, link, domain_id) VALUES (1, 'Le répondeur', NULL, 2025, 'Baptiste, imitateur de talent, ne parvient pas à vivre de son art. Un jour, il est approché par Pierre Chozène, romancier célèbre, qui lui propose de devenir son ‘répondeur’ en se faisant passer pour lui au téléphone…', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=318645.html', 1);
INSERT INTO notes (id, title, author, release, content, link, domain_id) VALUES (3, 'La venue de l''avenir', 'KLAPISCH Cédric', 2025, 'Aujourd’hui, en 2025, une trentaine de personnes issues d’une même famille apprennent qu’ils vont recevoir en héritage une maison abandonnée depuis des années. Quatre d''entre eux sont chargés d’en faire l''état des lieux.', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=326174.html', 1);
INSERT INTO notes (id, title, author, release, content, link, domain_id) VALUES (4, 'Veiller sur elle', 'ANDREA Jean-Baptiste', 2023, 'Mimo a tiré les mauvaises cartes. Né pauvre, il est confié en apprentissage à un sculpteur de pierre brutal et sans talent...', 'https://www.babelio.com/livres/Andrea-Veiller-sur-elle/1524339', 2);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
