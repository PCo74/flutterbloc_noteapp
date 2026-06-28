import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:diacritic/diacritic.dart';

import '../data/database_repository.dart';
import '../data/repository.dart';
import '../models/memo.dart';

part 'memo_event.dart';
part 'memo_state.dart';

EventTransformer<T> debounce<T>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).switchMap(mapper);
}

class SearchParams {
  final String text;
  final String field;
  final int domainId;

  const SearchParams({
    this.text = '',
    this.field = 'title',
    this.domainId = -2,
  });

  SearchParams copyWith({String? text, String? field, int? domainId}) {
    return SearchParams(
      text: text ?? this.text,
      field: field ?? this.field,
      domainId: domainId ?? this.domainId,
    );
  }
}

class MemoBloc extends Bloc<MemoEvent, MemoState> {
  final Repository<Memo> memoRepo;
  final DatabaseRepository dbRepo;

  late final StreamSubscription _dbSub;

  List<Memo> _allMemos = [];
  SearchParams _searchParams = const SearchParams();

  final Map<String, dynamic Function(Memo)> _fieldMap = {
    'title': (Memo m) => m.title,
    'author': (Memo m) => m.author,
    'release': (Memo m) => m.release,
    'content': (Memo m) => m.content,
    'link': (Memo m) => m.link,
    'rating': (Memo m) => m.rating,
  };

  String _normalize(String input) {
    return removeDiacritics(input).toLowerCase();
  }

  MemoBloc(this.memoRepo, this.dbRepo) : super(MemoInitial()) {
    _dbSub = dbRepo.onDatabaseChanged.listen((_) {
      add(MemoListRequested());
    });
    
    // Memo Events

    on<MemoListRequested>((event, emit) async {
      debugPrint(event.toString());
      emit(MemoLoading());
      try {
        final memos = await memoRepo.getAll();
        _allMemos = memos;
        emit(MemoListLoadSuccess(memos: memos, searchParams: _searchParams));
      } catch (e) {
        emit(MemoLoadFailure(e.toString()));
      }
    });

    on<MemoSearchChanged>((event, emit) async {
      _searchParams = event.searchParams;

      /*final memosByDomain = _searchParams.domainId != -1
          ? _allMemos
                .where((memo) => memo.domainId == _searchParams.domainId)
                .toList()
          : _allMemos;*/
      final memosByDomain = _searchParams.domainId == -2
          ? _allMemos
          : _searchParams.domainId == -1
          ? _allMemos.where((memo) => memo.domainId == null).toList()
          : _allMemos
                .where((memo) => memo.domainId == _searchParams.domainId)
                .toList();

      final filtered = memosByDomain.where((memo) {
        return _normalize(
          _fieldMap[_searchParams.field]!(memo).toString(),
        ).contains(_normalize(_searchParams.text));
      }).toList();
      emit(MemoListLoadSuccess(memos: filtered, searchParams: _searchParams));
      debounce(const Duration(milliseconds: 300));
    });

    on<MemoItemRequested>((event, emit) async {
      emit(MemoLoading());
      try {
        final memo = await memoRepo.getItemById(event.id);
        emit(MemoItemLoadSuccess(memo: memo));
      } on Exception catch (e) {
        emit(MemoLoadFailure(e.toString()));
      }
    });

    on<MemoSaveRequested>((event, emit) async {
      emit(MemoLoading());
      try {
        var memo = event.memo;
        int res;
        if (memo.id != null) {
          res = await memoRepo.update(memo);
        } else {
          res = await memoRepo.add(memo);
          memo = memo.copyWith(id: res); // Ensure ID is preserved after update
        }
        if (res > 0) {
          emit(MemoItemSaveSuccess(memo: event.memo));
          add(MemoListRequested());
        } else {
          emit(MemoSaveFailure('Failed to save memo'));
        }
      } on Exception catch (e) {
        emit(MemoLoadFailure(e.toString()));
      }
    });

    on<MemoDeleteRequested>((event, emit) async {
      try {
        int res = await memoRepo.delete(event.id);
        if (res > 0) {
          emit(MemoItemDeleteSuccess(event.id));
          add(MemoListRequested());
        }
      } catch (e) {
        emit(MemoLoadFailure(e.toString()));
      }
    });

    on<MemoDatabaseResetRequested>((event, emit) async {
      try {
        //await DatabaseProvider.reset();
        add(MemoListRequested());
      } catch (e) {
        emit(MemoLoadFailure(e.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    _dbSub.cancel(); // ⚠️ important !
    return super.close();
  }
}
