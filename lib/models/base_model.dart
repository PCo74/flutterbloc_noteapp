import 'package:equatable/equatable.dart';

abstract class BaseModel extends Equatable {
  final int? id;

  const BaseModel({this.id});

  Map<String, dynamic> toMap();

  BaseModel copyWith({int? id});

  @override
  List<Object?> get props => [id];

  /// Returns the CSV value for the model.
  String csvValue();

  /// Returns the CSV headers for the model.
  ///static String get csvHeaders => '';
}
