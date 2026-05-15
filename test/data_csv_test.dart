import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbloc_noteapp/data/data_csv.dart';
import 'package:flutterbloc_noteapp/models/base_model.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/models/memo.dart';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
//import 'package:test/test.dart';

class FakePathProviderPlatform extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getDownloadsPath() async {
    return '/Users/pco/Downloads/';
  }
}

Future<List<BaseModel>> domainsFromCsv(String filename) async {
  DataCsv dataCsv = DataCsv<Domain>(
    fromMap: (map) => Domain.fromMap(map),
    filename: filename,
    csvHeaders: Domain.csvHeaders,
  );
  return dataCsv.loadCsvToList();
}

Future<List<BaseModel>> memosFromCsv(String filename) async {
  DataCsv dataCsv = DataCsv<Memo>(
    fromMap: (map) => Memo.fromMap(map),
    filename: filename,
    csvHeaders: Memo.csvHeaders,
  );
  return dataCsv.loadCsvToList();
}

Future main() async {
  setUp(() async {
    PathProviderPlatform.instance = FakePathProviderPlatform();
  });

  //TestWidgetsFlutterBinding.ensureInitialized();

  test('read domains from CSV', () async {
    var domains = await domainsFromCsv('domains.csv');
    var expected =
        """Domain(2, Livre, {"name":"menu_book","codePoint":"58333","fontFamily":"MaterialIcons","pack":"material"}, 4294940672)""";
    expect(domains[1].toString(), expected);
  });

  test('error path', () async {
    expect(
      () async => await domainsFromCsv('xdomains.csv'),
      throwsA(isA<PathNotFoundException>()),
    );
  });

  test('error headers', () async {
    expect(
      () async => await domainsFromCsv('domains_no_headers.csv'),

      // Source - https://stackoverflow.com/a/13299055
      // Posted by Shailen Tuli, modified by community. See post 'Timeline' for change history
      // Retrieved 2026-05-12, License - CC BY-SA 4.0
      throwsA(
        predicate(
          (e) =>
              e is Exception &&
              e.toString() == 'Exception: Invalid CSV headers. Expected: id,name,icon,color',
        ),
      ),
    );
  });

  test('error Insufficient data', () async {
    expect(
      () async => await domainsFromCsv('domains_insufficient_data.csv'),
      throwsA(
        predicate(
          (e) =>
              e is Exception &&
              e.toString() ==
                  'Exception: Invalid CSV data. Row length does not match header length',
        ),
      ),
    );
  });

  test('error bad data', () async {
    expect(
      () async => await domainsFromCsv('domains_bad_data.csv'),
      throwsA(
        predicate(
          (e) =>
              e is Exception &&
              e.toString() ==
                  '''Exception: Data type error: type 'String' is not a subtype of type 'int?' in type cast''',
        ),
      ),
    );
  });

  test('read memos from CSV', () async {
    var memos = await memosFromCsv('memos.csv');
    expect(
      memos[1].toString(),
      'Memo(3, La venue de l\'avenir, Cédric KLAPISCH, 2025, Une grande famille apprend qu’elle va recevoir en héritage une maison abandonnée depuis des années. Quatre d\'entre eux sont chargés d’en faire l\'état des lieux. Avec Suzanne Lindon, Abraham Wapler, Vincent Macaigne, https://www.allocine.fr/film/fichefilm_gen_cfilm=326174.html, 3, 1)',
    );
  });

}
