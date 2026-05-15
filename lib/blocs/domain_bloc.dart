import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutterbloc_noteapp/data/database_repository.dart';
import '../data/repository.dart';
import '../models/domain.dart';

part 'domain_event.dart';
part 'domain_state.dart';

class DomainBloc extends Bloc<DomainEvent, DomainState> {
  final Repository<Domain> domainRepo;
  final DatabaseRepository dbRepo;

  late final StreamSubscription _dbSub;

  DomainBloc(this.domainRepo, this.dbRepo) : super(DomainInitial()) {
    // 🔥 écoute automatique
    _dbSub = dbRepo.onDatabaseChanged.listen((_) {
      //domainRepo.instance = _; // 🔥 update de l'instance dans le repo
      add(DomainListRequested());
    });

    // Domain Events
    on<DomainListRequested>((event, emit) async {
      debugPrint(event.toString());
      emit(DomainLoading());
      try {
        final domains = await domainRepo.getAll();
        emit(DomainListLoadSuccess(domains: domains));
      } catch (e) {
        emit(DomainLoadFailure(e.toString()));
      }
    });

    on<DomainItemRequested>((event, emit) async {
      emit(DomainLoading());
      try {
        final domain = await domainRepo.getItemById(event.id);
        emit(DomainItemLoadSuccess(domain: domain));
      } catch (e) {
        emit(DomainLoadFailure(e.toString()));
      }
    });

    on<DomainSaveRequested>((event, emit) async {
      emit(DomainLoading());
      try {
        var domain = event.domain;
        int res;
        if (domain.id != null) {
          res = await domainRepo.update(domain);
        } else {
          res = await domainRepo.add(domain);
          domain = domain.copyWith(id: res); // Set the ID after insertion
        }
        if (res > 0) {
          emit(DomainItemSaveSuccess(domain: event.domain));
          add(DomainListRequested());
        } else {
          emit(DomainSaveFailure('Failed to save domain'));
        }
        add(DomainListRequested());
      } on Exception catch (e) {
        emit(DomainSaveFailure(e.toString()));
      }
    });

    on<DomainDeleteRequested>((event, emit) async {
      try {
        int res = await domainRepo.delete(event.id);
        if (res > 0) {
          emit(DomainItemDeleteSuccess(event.id));
          add(DomainListRequested());
        }
      } catch (e) {
        emit(DomainLoadFailure(e.toString()));
      }
    });

  }

  @override
  Future<void> close() {
    _dbSub.cancel(); // ⚠️ important !
    return super.close();
  }
}
