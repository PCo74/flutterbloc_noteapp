part of 'domain_bloc.dart';

sealed class DomainEvent extends Equatable {
  const DomainEvent();

  @override
  List<Object?> get props => [];
}

class DomainListRequested extends DomainEvent {}

class DomainItemRequested extends DomainEvent {
  final int id;
  const DomainItemRequested(this.id);

  @override
  List<Object?> get props => [id];
}

class DomainAddRequested extends DomainEvent {
  final Domain domain;
  const DomainAddRequested(this.domain);

  @override
  List<Object> get props => [domain];
}

class DomainUpdateRequested extends DomainEvent {
  final Domain domain;
  const DomainUpdateRequested(this.domain);

  @override
  List<Object> get props => [domain];
}

class DomainSaveRequested extends DomainEvent {
  final Domain domain;

  const DomainSaveRequested(this.domain);

    @override
  List<Object> get props => [domain];
}

class DomainDeleteRequested extends DomainEvent {
  final int id;
  const DomainDeleteRequested(this.id);

  @override
  List<Object> get props => [id];
}

class DomainResetRequested extends DomainEvent {}
