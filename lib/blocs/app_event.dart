part of 'app_bloc.dart';

abstract class AppEvent {}

class AppResetRequested extends AppEvent {}

class AppInsertDataRequested extends AppEvent {}
