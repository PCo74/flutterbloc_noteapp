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
            'Invalid CSV data. Row length does not match header length');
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

  Future<List<T>> loadCsvToListV1() async {
    Directory downloadDirectory = await getDownloadDirectory();
    String filePath = '${downloadDirectory.path}/$filename';
    List<T> items = [];
    List<String>? headers;
    try {
      await for (final row in CsvFile.stream(filePath)) {
        if (headers == null) {
          headers = row.map((e) => e.toString()).toList();
          if (headers.join(',') != csvHeaders) {
            throw ArgumentError('Invalid CSV headers. Expected: $csvHeaders');
          }
          continue;
        }
        if (headers.length != row.length) {
          throw ArgumentError(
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
      throw ArgumentError('Data type error: ${e.toString()}');
    } on ArgumentError {
      rethrow;
    } 
    return items;
  }
}
