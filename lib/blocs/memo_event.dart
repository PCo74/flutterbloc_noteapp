part of 'memo_bloc.dart';

sealed class MemoEvent extends Equatable {
  const MemoEvent();

  @override
  List<Object?> get props => [];
}

class MemoListRequested extends MemoEvent {}

class MemoSearchChanged extends MemoEvent {
  final SearchParams searchParams;
  const MemoSearchChanged(this.searchParams);

  @override
  List<Object> get props => [searchParams];
}

class MemoItemRequested extends MemoEvent {
  final int id;
  const MemoItemRequested(this.id);

  @override
  List<Object> get props => [id];
}

class MemoAddRequested extends MemoEvent {
  final Memo memo;
  const MemoAddRequested(this.memo);

  @override
  List<Object> get props => [memo];
}

class MemoUpdateRequested extends MemoEvent {
  final Memo memo;
  const MemoUpdateRequested(this.memo);

  @override
  List<Object> get props => [memo];
}

class MemoSaveRequested extends MemoEvent {
  final Memo memo;

  const MemoSaveRequested(this.memo);

    @override
  List<Object> get props => [memo];
}

class MemoDeleteRequested extends MemoEvent {
  final int id;
  const MemoDeleteRequested(this.id);

  @override
  List<Object> get props => [id];
}

class MemoDatabaseResetRequested extends MemoEvent {

  const MemoDatabaseResetRequested();

  @override
  List<Object> get props => [];
}
