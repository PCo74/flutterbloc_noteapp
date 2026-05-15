import 'package:flutterbloc_noteapp/data/database_provider.dart';
import 'package:flutterbloc_noteapp/data/domain_repository.dart';
import 'package:flutterbloc_noteapp/data/memo_repository.dart';
import 'package:flutterbloc_noteapp/data/repository.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/models/memo.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:test/test.dart';

Future main() async {
  sqfliteFfiInit();
  final databaseFactory = databaseFactoryFfi;
  final Database db = await databaseFactory.openDatabase(inMemoryDatabasePath);
  await db.execute(DatabaseProvider.createDomainsTable);
  await db.execute(DatabaseProvider.createMemosTable);

  final Repository<Domain> domainRepo = DomainRepository(db: db);
  final Repository<Memo> memoRepo = MemoRepository(db: db);

  setUpAll(() async {
    await db.execute("""
DELETE FROM domains;
INSERT INTO domains (id, name, icon, color) VALUES
(1, 'Film', '{"name":"videocam"...}', 4283215696),
(2, 'Livre', '{"name":"menu_book"...', 4294940672),
(3, 'Musique', '{"name":"queue_music"...}', 4287985101)
""");
    await db.execute("""
DELETE FROM memos;
INSERT INTO memos (id, title, author, release, content, link, rating, domain_id) VALUES
(1, 'Le répondeur', 'GODET Fabienne', 2026, 'Pierre Chozène, romancier célèbre, propose à un imitateur de talent, de devenir son ‘répondeur’ en se faisant passer pour lui au téléphone…', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=318645.html', 2, 1),
(2, 'La venue de l''avenir', 'Cédric KLAPISCH', 2025, 'Une grande famille apprend qu’elle va recevoir en héritage une maison abandonnée depuis des années. Quatre d''entre eux sont chargés d’en faire l''état des lieux. Avec Suzanne Lindon, Abraham Wapler, Vincent Macaigne', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=326174.html', 3, 1),
(3, 'Veiller sur elle', 'ANDREA Jean-Baptiste', 2023, 'Mimo a tiré les mauvaises cartes. Né pauvre, il est confié en apprentissage à un sculpteur de pierre brutal et sans talent...', 'https://www.babelio.com/livres/Andrea-Veiller-sur-elle/1524339', 3, 2),
(4, 'Le chant des fôrets', 'Vincent MUNIER', 2025, 'invitation au coeur des forêts des Vosges', 'https://www.allocine.fr/film/fichefilm_gen_cfilm=321789.html', 1, 1)
""");
  });

  tearDownAll(() async {
    await db.close();
  });

  test('query domains', () async {
    var result = await db.query('domains');
    var matcher = '[{id: 1, name: Film, icon: {"name":"videocam"...}, color: 4283215696}, {id: 2, name: Livre, icon: {"name":"menu_book"..., color: 4294940672}, {id: 3, name: Musique, icon: {"name":"queue_music"...}, color: 4287985101}]';
    expect(result.toString(), matcher);
  });

  test('domains getAll', () async {
    var result = await domainRepo.getAll(orderByIndexColumn: 1);
    var matcher = '[Domain(1, Film, {"name":"videocam"...}, 4283215696), Domain(2, Livre, {"name":"menu_book"..., 4294940672), Domain(3, Musique, {"name":"queue_music"...}, 4287985101)]';
    expect(result.toString(), matcher);  });

  test('get domain by id', () async {
    var result = await domainRepo.getItemById(1);
    var expected = 'Domain(1, Film, {"name":"videocam"...}, 4283215696)';
    expect(result.toString(), expected);
  });

  test('get memo by id', () async {
    var result = await memoRepo.getItemById(4);
    var expected = "Vincent MUNIER";
    expect(result.author, expected);
  });

  test('remove musique domain', () async {
    // returns the number of rows affected.
    var result = await domainRepo.delete(3); // remove musique domain
    expect(result, 1); // one row deleted
  });

  test('remove domain which does not exist', () async {
    // returns the number of rows affected.
    var result = await domainRepo.delete(-1); // remove non-existent domain
    expect(result, 0); // no row deleted
  });

  test('return values for SQL INSERT', () async {
    Domain domain1 = Domain(
      id: 1,
      name: "Film d'aventure",
      icon: '{"name":"videocam"...}',
      color: 4283215696,
    );
    Domain domain2 = Domain(
      id: 1,
      name: 'Film d\'aventure',
      icon: '{"name":"videocam"...}',
      color: 4283215696,
    );
    var result = '(1, \'Film d\\\'aventure\', \'{"name":"videocam"...}\', \'4283215696\')';
    expect(result, domain1.insertValueSql());
    expect(result, domain2.insertValueSql());
  });
}
