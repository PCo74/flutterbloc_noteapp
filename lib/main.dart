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

//import 'package:flutter_localizations/flutter_localizations.dart';
// https://stackoverflow.com/questions/56675248/applocalizations-without-calling-ofcontext-every-time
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
      textTheme: base.textTheme.copyWith(
        labelLarge: base.textTheme.labelLarge?.copyWith(
          fontSize: 18 * fontSizeFactor,
        ),
      ),
    );
  }

  void changeSizeFont(bool more) {
    setState(() {
      factor += (more ? 1 : -1) * 0.5;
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
          debugShowCheckedModeBanner: false,
          title: 'Memo Culture',
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: myTheme(factor),
          //locale: const Locale('fr'),
          home: HomePage(changeSizeFont: (more) => changeSizeFont(more)),
        ),
      ),
    );
  }
}
