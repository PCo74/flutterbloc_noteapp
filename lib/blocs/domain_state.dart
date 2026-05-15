part of 'domain_bloc.dart';

sealed class DomainState extends Equatable {
  const DomainState();

  @override
  List<Object?> get props => [];
}

class DomainInitial extends DomainState {}

class DomainLoading extends DomainState {}

class DomainListLoadSuccess extends DomainState {
  final List<Domain> domains;
  const DomainListLoadSuccess({required this.domains});
  
  @override
  List<Object?> get props => [domains];
}

class DomainItemLoadSuccess extends DomainState {
  final Domain domain;
  const DomainItemLoadSuccess({required this.domain});

  @override
  List<Object?> get props => [domain];
}

class DomainItemSaveSuccess extends DomainState {
  final Domain domain;
  const DomainItemSaveSuccess({required this.domain});

  @override
  List<Object?> get props => [domain];
}

final class DomainItemDeleteSuccess extends DomainState {
  final int id;
  const DomainItemDeleteSuccess(this.id);

  @override
  List<Object?> get props => [id];
}


class DomainLoadFailure extends DomainState {
  final String message;
  const DomainLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class DomainSaveFailure extends DomainState {
  final String message;
  const DomainSaveFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class DomainDeleteFailure extends DomainState {
  final String message;
  const DomainDeleteFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class DomainResetDone extends DomainState {}
