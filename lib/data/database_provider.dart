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
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
        },
        onCreate: (db, version) async {
          await db.execute(createDomainsTable);
          await db.execute(insertInitialDomains);
          await db.execute(createMemosTable);
          await db.execute(insertInitialMemos);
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
    title     TEXT        NOT NULL,
    author    TEXT,
    release   INTEGER (4),
    content   TEXT,
    link      TEXT,
    rating    INTEGER     DEFAULT (0) 
                          CHECK (rating >= 0 AND 
                                 rating <= 3),
    domain_id INTEGER     REFERENCES domains (id) ON DELETE SET NULL
                          DEFAULT NULL
);
  ''';

  static String get insertInitialDomains => '''
INSERT INTO domains (id, name, icon, color) VALUES
(1, 'Film', '{"name":"videocam","codePoint":"59048","fontFamily":"MaterialIcons","pack":"material"}', 4283215696),
(2, 'Livre', '{"name":"menu_book","codePoint":"58333","fontFamily":"MaterialIcons","pack":"material"}', 4294940672),
(3, 'Musique', '{"name":"queue_music","codePoint":"58620","fontFamily":"MaterialIcons","pack":"material"}', 4294951175),
(4, 'Scène', '{"name":"theater_comedy","codePoint":"58964","fontFamily":"MaterialIcons","pack":"material"}', 4293467747),
(5, 'Peinture', '{"name":"color_lens","codePoint":"57724","fontFamily":"MaterialIcons","pack":"material"}', 4288423856);
  ''';

  static String get insertInitialMemos => '''
INSERT INTO memos (id, title, author, release, content, link, rating, domain_id) VALUES
(1, 'Le répondeur', 'GODET Fabienne', 2026, 'Un romancier célèbre propose un imitateur de talent de devenir son ‘répondeur’
[ Denis Podalydès, Salif Cissé ]', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=318645.html', 3, 1),
(2, 'La venue de l''avenir', 'Cédric KLAPISCH', 2025, 'Une grande famille hérite d''une maison abandonnée depuis des années. Quatre d''entre eux sont chargés d’en faire l''état des lieux.
[ Suzanne Lindon, Abraham Wapler, Vincent Macaigne ]', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=326174.html', 3, 1),
(3, 'Veiller sur elle', 'ANDREA Jean-Baptiste', 2023, 'Mimo a tiré les mauvaises cartes. Né pauvre, il est confié en apprentissage à un sculpteur de pierre brutal et sans talent ...', 'https://www.babelio.com/livres/Andrea-Veiller-sur-elle/1524339', 3, 2),
(4, 'Le chant des fôrets', 'Vincent MUNIER', 2025, 'Invitation au coeur des forêts des Vosges', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=321789.html', 2, 1),
(5, 'Murmuration 2', 'BERRABAH Sadeck', 2026, 'fusion de hip-hop et danse contemporaine dans un spectacle géométrique et synchronisé !', '', 3, 4),
(6, 'Les demoiselles d''Avignon', 'Pablo PICASSO', 1907, 'Une des œuvres les plus réputées de l’art moderne', 'https://www.riseart.com/fr/article/2703/l-oeuvre-a-la-loupe-les-demoiselles-d-avignon-de-picasso', 3, 5);
  ''';
}
