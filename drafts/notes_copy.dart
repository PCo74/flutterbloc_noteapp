import 'dart:convert';
import 'package:equatable/equatable.dart';

Notes notesFromMap(String str) => Notes.fromMap(json.decode(str));
String notesToMap(Notes data) => json.encode(data.toMap());

class Notes extends Equatable{
  final int? noteId;
  final String title;
  final int year;
  final String content;
  final String link;

  const Notes({
    this.noteId,
    required this.title,
    required this.year,
    required this.content,
    required this.link,
  });

  factory Notes.fromMap(Map<String, dynamic> json) => Notes(
    noteId: json["noteId"],
    title: json["title"],
    year: json["year"],
    content: json["content"],
    link: json["link"],
  );

  Map<String, dynamic> toMap() => {
    "noteId": noteId,
    "title": title,
    "year": year,
    "content": content,
    "link": link,
  };

  @override
  List<Object?> get props => [noteId, title, year, content, link];
}