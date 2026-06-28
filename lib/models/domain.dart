import 'package:flutterbloc_noteapp/models/base_model.dart';
import 'package:flutterbloc_noteapp/constants.dart';

class Domain extends BaseModel {
  final String name;
  final String icon;
  final int color;

  const Domain({
    super.id,
    required this.name,
    this.icon = Constants.defaultIcon,
    this.color = Constants.defaultColor,
  });

  factory Domain.fromMap(Map<String, dynamic> json) => Domain(
    id: json['id'] as int?,
    name: json['name'] as String,
    icon: json['icon'] as String? ?? Constants.defaultIcon,
    color: json['color'] as int? ?? Constants.defaultColor,
  );

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'icon': icon,
    'color': color,
  };

  @override
  Domain copyWith({int? id, String? name, String? icon, int? color}) {
    return Domain(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }

  @override
  List<Object?> get props => [id, name, icon, color];

  static String get fieldUnique => "name";

  String insertValueSql() {
    String esc(dynamic value) => value.toString().replaceAll("'", "\\'");
    return "($id, '${esc(name)}', '${esc(icon)}', '${esc(color)}')";
  }
  
  @override
  String csvValue() {
    String esc(dynamic value) => value.toString().replaceAll("\"", "\"\"");
    return '$id,"${esc(name)}","${esc(icon)}",${esc(color)}';
  }

  static String get csvHeaders => 'id,name,icon,color';
}
