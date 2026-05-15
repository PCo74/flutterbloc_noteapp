import 'package:equatable/equatable.dart';
abstract class UserState extends Equatable {
const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {
// Initial state...
}
class UserError extends UserState {
  final String error;

  const UserError({required this.error});

  @override
  List<Object> get props => [error];
}