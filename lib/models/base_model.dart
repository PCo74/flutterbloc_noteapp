import 'package:equatable/equatable.dart';

abstract class BaseModel extends Equatable {
  final int? id;

  const BaseModel({this.id});

  Map<String, dynamic> toMap();

  @override
  List<Object?> get props => [id];

  /// Returns the CSV headers for the model.
  ///static String get csvHeaders => '';
}
