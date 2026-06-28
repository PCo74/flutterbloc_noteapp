import 'package:flutterbloc_noteapp/models/base_model.dart';

class Memo extends BaseModel {
  final String title;
  final String author;
  final int release;
  final String content;
  final String link;
  final int rating;
  final int? domainId;

  const Memo({
    super.id,
    required this.title,
    required this.author,
    required this.release,
    required this.content,
    required this.link,
    required this.rating,  
    required this.domainId,
  });

  factory Memo.fromMap(Map<String, dynamic> json) => Memo(
    id: json["id"] as int?,
    title: json["title"] as String,
    author: json["author"] ?? '',
    release: json["release"] as int,
    content: json["content"] ?? '',
    link: json["link"] ?? '',
    rating: json["rating"] as int,
    domainId: json["domain_id"] as int?,
  );

  @override
  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "author": author,
    "release": release,
    "content": content,
    "link": link,
    "rating": rating,
    "domain_id": domainId,
  };

  @override
  Memo copyWith({
    int? id,
    String? title,
    String? author,
    int? release,
    String? content,
    String? link,
    int? rating,
    int? domainId,
  }) {
    return Memo(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      release: release ?? this.release,
      content: content ?? this.content,
      link: link ?? this.link,
      rating: rating ?? this.rating,
      domainId: domainId ?? this.domainId,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    author,
    release,
    content,
    link,
    rating,
    domainId,
  ];

  @override
  String csvValue() {
    /// To encode a field containing comma (,) or double-quote (") characters,
    /// enclose the field in double-quotes !
    String esc(dynamic value) => value.toString().replaceAll("\"", "\"\"");
    return '$id,"${esc(title)}","${esc(author)}",$release,"${esc(content)}","${esc(link)}",$rating,${domainId ?? ""}';
  }

  static String get fieldUnique => 'title';

  static String get csvHeaders => 'id,title,author,release,content,link,rating,domain_id';

}
