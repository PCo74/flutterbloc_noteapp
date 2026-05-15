part of 'memo_bloc.dart';

sealed class MemoState extends Equatable {
  const MemoState();

  @override
  List<Object?> get props => [];
}

final class MemoInitial extends MemoState {
  const MemoInitial();
}

final class MemoLoading extends MemoState {
  const MemoLoading();
}

final class MemoListLoadSuccess extends MemoState {
  final List<Memo> memos;
  final SearchParams searchParams;

  const MemoListLoadSuccess({required this.memos,required this.searchParams});

  @override
  List<Object?> get props => [memos, searchParams];
}

final class MemoFilteredListLoadSuccess extends MemoState {
  final List<Memo> memos;
  final SearchParams searchParams;

  const MemoFilteredListLoadSuccess({
    required this.memos,
    required this.searchParams,
  });

  @override
  List<Object?> get props => [memos, searchParams];
}

final class MemoItemLoadSuccess extends MemoState {
  final Memo memo;
  const MemoItemLoadSuccess({required this.memo});

  @override
  List<Object?> get props => [memo];
}

class MemoItemSaveSuccess extends MemoState {
  final Memo memo;
  const MemoItemSaveSuccess({required this.memo});

  @override
  List<Object?> get props => [memo];
}

final class MemoItemDeleteSuccess extends MemoState {
  final int id;
  const MemoItemDeleteSuccess(this.id);

  @override
  List<Object?> get props => [id];
}

class MemoLoadFailure extends MemoState {
  final String message;
  const MemoLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class MemoSaveFailure extends MemoState {
  final String message;
  const MemoSaveFailure(this.message);

  @override
  List<Object?> get props => [message];
}
