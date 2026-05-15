--
-- Fichier généré par SQLiteStudio v3.4.13 sur ven. mars 13 09:18:17 2026
--
-- Encodage texte utilisé : UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tableau : memos
CREATE TABLE IF NOT EXISTS memos (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, author TEXT, release INTEGER (4), content TEXT, link TEXT, domain_id INTEGER REFERENCES domains (id));
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (1, 'Le répondeur', 'GODET Fabienne', 2026, 'Pierre Chozène (Denis Podalydès), romancier célèbre, propose à Baptiste (Salif Cissé), imitateur de talent, de devenir son ‘répondeur’ en se faisant passer pour lui au téléphone…', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=318645.html', 1);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (3, 'La venue de l''avenir', 'Cédric KLAPISCH', 2025, 'Une grande famille apprend qu’elle va recevoir en héritage une maison abandonnée depuis des années. Quatre d''entre eux sont chargés d’en faire l''état des lieux. Avec Suzanne Lindon, Abraham Wapler, Vincent Macaigne', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=326174.html', 1);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (4, 'Veiller sur elle', 'ANDREA Jean-Baptiste', 2023, 'Mimo a tiré les mauvaises cartes. Né pauvre, il est confié en apprentissage à un sculpteur de pierre brutal et sans talent...', 'https://www.babelio.com/livres/Andrea-Veiller-sur-elle/1524339', 2);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (5, 'Le chant des fôrets', 'Vincent MUNIER', 2025, 'invitation au coeur des forêts des Vosges', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=321789.html', 1);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (9, 't3', 'x', 2026, 'c3', '', 4);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (11, 'Murmuration 2', 'BERRABAH Sadeck', 2026, 'fusion de hip-hop et danse contemporaine dans un spectacle géométrique et synchronisé !', '', 4);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (13, 'A20', 'Autoroute', 2026, 'C20', '', 2);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (14, 'T30', 'x', 2026, 'C30', '', 2);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (17, 'nouveau', 'a111', 2026, 'c111', 'l1', 3);
INSERT INTO memos (id, title, author, release, content, link, domain_id) VALUES (19, 'Demoiselles d''Avignon (les)', 'Pablo Picasso', 1907, 'Une des œuvres les plus réputées de l’art moderne, avec son esthétique bouleversante pour l’époque et le sujet en lui-même', 'https://www.riseart.com/fr/article/2703/l-oeuvre-a-la-loupe-les-demoiselles-d-avignon-de-picasso', 9);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
