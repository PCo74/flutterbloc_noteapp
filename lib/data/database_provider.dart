import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutterbloc_noteapp/constants.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseProvider {
  static const _databaseName = "memo_culture";
  static const _databaseVersion = 1;

  static Database? _instance;

  static Future<Database?> get instance async =>
      _instance ??= await _initDatabase();

  static Future<Database?> reset() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, "$_databaseName.db");
    _instance?.close();
    await databaseFactory.deleteDatabase(path);
    _instance = await _initDatabase();
    return _instance;
  }

  static Future<Database?> insertData() async {
    execBatchProcessing(_instance!, insertInitialDomains);
    execBatchProcessing(_instance!, insertInitialMemos);
    return _instance;
  }

  static Future<Database?> _initDatabase() async {
    if (kDebugMode) {
      print('Initializing database...');
    }
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, "$_databaseName.db");
    Database database;
    try {
      database = await openDatabase(
        path,
        version: _databaseVersion,
        onCreate: (db, version) async {
          await db.execute(createDomainsTable);
          await db.execute(createMemosTable);
        },
      );
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Error initializing database: $e');
      }
      rethrow; // Rethrow the exception after logging it
    }
    return database;
  }

  static Future<void> execBatchProcessing(Database db, String commands) async {
    List<String> sqlCommands = commands.split(';');
    
    final batch = db.batch();
    var i = 0;
    for (var command in sqlCommands) {
      final trimmed = command.trim();
      if (trimmed.isEmpty) continue;
      if (trimmed.startsWith('--')) continue; // Skip comment lines
      if (kDebugMode) {
        print('${++i}: Executing SQL command: [$trimmed]');
      }
      batch.execute(trimmed); // ❗ sans ;
    }
    await batch.commit(noResult: true, continueOnError: false);
  }

  static String get createDomainsTable =>
      '''
CREATE TABLE IF NOT EXISTS domains (
  id          INTEGER     PRIMARY KEY AUTOINCREMENT,
  name        TEXT,
  icon        TEXT        DEFAULT ('${Constants.defaultIcon}'),
  color       INTEGER     DEFAULT (${Constants.defaultColor})
);
  ''';

  static String get createMemosTable => '''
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
  ''';

  static String get insertInitialDomains => '''
-- PRAGMA foreign_keys = OFF;
DELETE FROM domains;
-- PRAGMA foreign_keys = ON;
INSERT INTO domains (id, name) VALUES (99, 'ZDomaine 99');
INSERT INTO domains (id, name, icon, color) VALUES
(1, 'Film', '{"name":"videocam","codePoint":"59048","fontFamily":"MaterialIcons","pack":"material"}', 4283215696),
(2, 'Livre', '{"name":"menu_book","codePoint":"58333","fontFamily":"MaterialIcons","pack":"material"}', 4294940672),
(3, 'Musique', '{"name":"queue_music","codePoint":"58620","fontFamily":"MaterialIcons","pack":"material"}', 4287985101),
(4, 'Scène', '{"name":"theater_comedy","codePoint":"58964","fontFamily":"MaterialIcons","pack":"material"}', 4293467747),
(9, 'Peinture', '{"name":"color_lens","codePoint":"57724","fontFamily":"MaterialIcons","pack":"material"}', 4288423856);
-- PRAGMA foreign_keys = ON;
  ''';

  static String get insertInitialMemos => '''
DELETE FROM memos;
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
  ''';
}
