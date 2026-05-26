import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/data/database_provider.dart';
import 'package:flutterbloc_noteapp/data/database_repository.dart';
import 'package:flutterbloc_noteapp/data/domain_repository.dart';
import 'package:flutterbloc_noteapp/data/memo_repository.dart';
import 'package:flutterbloc_noteapp/home_page.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';
import 'package:sqflite/sqflite.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Database? dbInstance = await DatabaseProvider.instance;
  runApp(MyApp(dbInstance: dbInstance));
}

class MyApp extends StatefulWidget {
  final Database? dbInstance;
  const MyApp({super.key, required this.dbInstance});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double factor = 1.0;

  ThemeData myTheme(double fontSizeFactor) {
    final base = ThemeData.light();
    return base.copyWith(
      textTheme: base.textTheme.apply(fontSizeFactor: factor, fontSizeDelta: 0),
    );
  }

  void changeSizeFont(bool more) {
    setState(() {
      factor += (more ? 1 : -1) * 0.2;
      factor = factor.clamp(0.8, 2.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.dbInstance == null) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('Error initializing database')),
        ),
      );
    }
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => DatabaseRepository()),
        RepositoryProvider(
          create: (_) => MemoRepository(db: widget.dbInstance!),
        ),
        RepositoryProvider(
          create: (_) => DomainRepository(db: widget.dbInstance!),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => MemoBloc(
              context.read<MemoRepository>(),
              context.read<DatabaseRepository>(),
            )..add(MemoListRequested()),
          ),
          BlocProvider(
            create: (context) => DomainBloc(
              context.read<DomainRepository>(),
              context.read<DatabaseRepository>(),
            )..add(DomainListRequested()),
          ),
        ],

        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(factor)),
            child: child!,
          ),
          debugShowCheckedModeBanner: false,
          title: 'Memo Culture',
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          //locale: const Locale('en'),
          home: HomePage(changeSizeFont: (more) => changeSizeFont(more)),
        ),
      ),
    );
  }
}
