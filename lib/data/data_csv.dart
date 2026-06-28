import 'dart:io';
import 'package:downloadsfolder/downloadsfolder.dart';
import 'package:flutterbloc_noteapp/models/base_model.dart';
import 'package:csv_plus/io.dart';

class DataCsv<T extends BaseModel> {
  final T Function(Map<String, dynamic>) fromMap;
  final String filename;
  final String csvHeaders;

  DataCsv({
    required this.fromMap,
    required this.filename,
    required this.csvHeaders,
  });

  Future<String> exportListToCsv(List<T> list) async {
    Directory downloadDirectory = await getDownloadDirectory();
    String filePath = '${downloadDirectory.path}/export_$filename';
    String csvContent =
        '$csvHeaders\n${list.map((e) => e.csvValue()).join('\n')}';
    try {
      File file = File(filePath);
      await file.writeAsString(csvContent);
    } on PathNotFoundException {
      rethrow;
    } on Exception catch (e) {
      throw Exception('Failed to export CSV: ${e.toString()}');
    }
    return filePath;
  }

  Future<List<T>> loadCsvToList() async {
    Directory downloadDirectory = await getDownloadDirectory();
    String filePath = '${downloadDirectory.path}/$filename';
    List<T> items = [];
    List<String>? headers;
    try {
      await for (final row in CsvFile.stream(filePath)) {
        if (headers == null) {
          headers = row.map((e) => e.toString()).toList();
          if (headers.join(',') != csvHeaders) {
            throw Exception('Invalid CSV headers. Expected: $csvHeaders');
          }
          continue;
        }
        if (headers.length != row.length) {
          throw Exception(
            'Invalid CSV data. Row length does not match header length',
          );
        }
        final map = <String, dynamic>{
          for (int i = 0; i < headers.length; i++) headers[i]: row[i],
        };
        items.add(fromMap(map));
      }
    } on PathNotFoundException {
      rethrow;
    } on TypeError catch (e) {
      throw Exception('Data type error: ${e.toString()}');
    }
    return items;
  }
}
