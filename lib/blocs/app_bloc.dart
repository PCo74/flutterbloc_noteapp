import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/data/database_provider.dart';
//import 'package:flutterbloc_noteapp/data/database_provider.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc() : super(AppInitial()) {
    on<AppResetRequested>((event, emit) async {
      await DatabaseProvider.reset();
      emit(AppResetDone());
    });

    on<AppInsertDataRequested>((event, emit) async {
      await DatabaseProvider.insertData();
      emit(AppInsertDataDone());
    });
  }
}
