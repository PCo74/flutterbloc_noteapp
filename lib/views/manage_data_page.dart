import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';
import 'package:flutterbloc_noteapp/data/domain_repository.dart';
import 'package:flutterbloc_noteapp/data/data_csv.dart';
import 'package:flutterbloc_noteapp/data/memo_repository.dart';
import 'package:flutterbloc_noteapp/data/repository.dart';
import 'package:flutterbloc_noteapp/models/base_model.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/models/memo.dart';
import 'package:flutterbloc_noteapp/widgets/app_bar_zoom.dart';

class ManageDataPage extends StatelessWidget {
  final VoidCallback onResetDone;
  final VoidCallback onResetDoneMemo;
  final VoidCallback onResetDoneDomain;
  final void Function(bool) changeSizeFont;

  const ManageDataPage({
    super.key,
    required this.onResetDone,
    required this.onResetDoneMemo,
    required this.onResetDoneDomain,
    required this.changeSizeFont,
  });

  Future<List<Domain>?> domainsFromCsv(BuildContext context) async {
    return loadListFromCsv<Domain>(
      context: context,
      filename: 'domains.csv',
      csvHeaders: Domain.csvHeaders,
      fromMap: context.read<DomainRepository>().fromMap,
    );
  }

  Future<List<Memo>?> memosFromCsv(BuildContext context) async {
    return loadListFromCsv<Memo>(
      context: context,
      filename: 'memos.csv',
      csvHeaders: Memo.csvHeaders,
      fromMap: context.read<MemoRepository>().fromMap,
    );
  }

  /// à poursuivre : factoriser les fonctions d'import pour éviter les répétitions de code !
  Future<(int, Map<dynamic, dynamic>)>
  insertModelListToTable<T1 extends BaseModel, T2 extends Bloc>({
    required BuildContext context,
    required Repository repository,
    required Equatable event,
    required void Function()? onSuccess,
    required List<T1>? modelList,
    required T2 bloc,
  }) async {
    if (modelList == null || !context.mounted) return (-1, {});

    final (nbImported, changeIdsTo) = await insertListToTable<T1>(
      context: context,
      repository: repository,
      list: modelList,
      bloc: context.read<T2>(),
      event: event,
      onSuccess: onSuccess,
    );
    return (nbImported, changeIdsTo);
  }

  @override
  Widget build(BuildContext context) {
    Future<(int, Map<dynamic, dynamic>)> domainsImport() async {
      List<Domain>? domains = await domainsFromCsv(context);
      if (domains == null || !context.mounted) return (-1, {});

      return await insertModelListToTable<Domain, DomainBloc>(
        context: context,
        repository: context.read<DomainRepository>(),
        modelList: domains,
        bloc: context.read<DomainBloc>(),
        event: DomainListRequested(),
        onSuccess: onResetDoneDomain,
      );
    }

    Future<(int, Map<dynamic, dynamic>)> memosImport() async {
      List<Memo>? memos = await memosFromCsv(context);
      if (memos == null || !context.mounted) return (-1, {});

      return await insertModelListToTable<Memo, MemoBloc>(
        context: context,
        repository: context.read<MemoRepository>(),
        modelList: memos,
        bloc: context.read<MemoBloc>(),
        event: MemoListRequested(),
        onSuccess: onResetDoneMemo,
      );
    }

    Future<(int, Map<dynamic, dynamic>)> allImport() async {
      final (nbImported1, changeIdsTo1) = await domainsImport();
      if (nbImported1 < 0 || !context.mounted) return (-1, {});

      List<Memo>? memos = await memosFromCsv(context);
      if (memos == null || !context.mounted) return (-1, {});

      List<Memo> checkedMemos = checkMemosFK(memos, changeIdsTo1);

      final (nbImported2, changeIdsTo2) = await insertListToTable<Memo>(
        context: context,
        repository: context.read<MemoRepository>(),
        list: checkedMemos,
        bloc: context.read<MemoBloc>(),
        event: MemoListRequested(),
        onSuccess: onResetDoneMemo,
      );
      return (nbImported1 + nbImported2, {...changeIdsTo1, ...changeIdsTo2});
    }

    Future<void> allExport() async {
      final domainRepository = context.read<DomainRepository>();
      final memoRepository = context.read<MemoRepository>();

      final domains = await domainRepository.getAll();
      final memos = await memoRepository.getAll();
      if (!context.mounted) return;

      exportListToCsv<Domain>(
        context: context,
        filename: 'domains.csv',
        csvHeaders: Domain.csvHeaders,
        fromMap: domainRepository.fromMap,
        list: domains,
      );
      exportListToCsv<Memo>(
        context: context,
        filename: 'memos.csv',
        csvHeaders: Memo.csvHeaders,
        fromMap: memoRepository.fromMap,
        list: memos,
      );
    }

    return Scaffold(
      appBar: AppBarZoom(title: 'Manage Data', changeSizeFont: changeSizeFont),
      body: Column(
        children: [
          ImportButton(
            label: context.l10n.import_domains,
            onPressed: domainsImport,
          ),
          ImportButton(
            label: context.l10n.import_memos,
            onPressed: memosImport,
          ),
          ImportButton(
            label: context.l10n.import_all_data,
            onPressed: allImport,
          ),
          ImportButton(
            label: context.l10n.export_all_data,
            onPressed: allExport,
          ),
        ],
      ),
    );
  }

  Future<void> exportListToCsv<T extends BaseModel>({
    required BuildContext context,
    required String filename,
    required String csvHeaders,
    required T Function(Map<String, dynamic>) fromMap,
    required List<T> list,
  }) async {
    final dataCsv = DataCsv<T>(
      fromMap: fromMap,
      filename: filename,
      csvHeaders: csvHeaders,
    );
    try {
      String filePath = await dataCsv.exportListToCsv(list);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('File exported to: $filePath'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on Exception catch (e) {
      if (context.mounted) DialogError.showError(context, e.toString());
    }
  }

  /// Load CSV file and convert it to a list of objects of type T
  Future<List<T>?> loadListFromCsv<T extends BaseModel>({
    required BuildContext context,
    required String filename,
    required String csvHeaders,
    required T Function(Map<String, dynamic>) fromMap,
  }) async {
    final dataCsv = DataCsv<T>(
      fromMap: fromMap,
      filename: filename,
      csvHeaders: csvHeaders,
    );
    List<T>? list;
    try {
      list = await dataCsv.loadCsvToList();
    } on Exception catch (e) {
      if (context.mounted) DialogError.showError(context, e.toString());
      return null;
    }
    return list;
  }

  /// Insert a list of objects of type T into the database and update the corresponding Bloc
  Future<(int, Map<dynamic, dynamic>)> insertListToTable<T extends BaseModel>({
    required BuildContext context,
    required Repository repository,
    required List<T> list,
    void Function()? onSuccess,
    required Object bloc,
    required Object event,
  }) async {
    int nbImported = -1;
    Map<dynamic, dynamic> changeIdsTo = {};

    try {
      (nbImported, changeIdsTo) = await repository.import(list);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('[$T] ${context.l10n.nb_data_inserted(nbImported)}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on Exception catch (e) {
      if (context.mounted) DialogError.showError(context, e.toString());
    }

    if (nbImported < 0 || !context.mounted) return (-1, {});

    switch (bloc) {
      case DomainBloc _:
        context.read<DomainBloc>().add(event as DomainEvent);
      case MemoBloc _:
        context.read<MemoBloc>().add(event as MemoEvent);
    }
    onSuccess!();
    return (nbImported, changeIdsTo);
  }

  /// Check the foreign keys of the memos and update them if necessary
  List<Memo> checkMemosFK(List<Memo> memos, Map<dynamic, dynamic> changeIdsTo) {
    List<Memo> result = [];
    for (Memo memo in memos) {
      if (changeIdsTo.containsKey(memo.domainId)) {
        result.add(memo.copyWith(domainId: changeIdsTo[memo.domainId]!));
      } else {
        result.add(memo);
      }
    }
    return result;
  }
}

class ImportButton extends StatelessWidget {
  final String label;
  final Future<void> Function() onPressed;

  const ImportButton({super.key, required this.label, required this.onPressed});

  ButtonStyle? get buttonStyle => ButtonStyle(
    //padding: WidgetStateProperty.all(EdgeInsets.all(16.0)),

    //fixedSize: WidgetStateProperty.all(Size(200, 50)),
    //side: WidgetStateProperty.all(BorderSide(color: Colors.red, width: 2)),
    //minimumSize: WidgetStateProperty.all(Size(400, 50)),
    //alignment: Alignment.centerLeft,
    backgroundColor: WidgetStateProperty.all(Colors.lightBlue),
    foregroundColor: WidgetStateProperty.all(Colors.white),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: buttonStyle,
        child: Text(label),
      ),
    );
  }
}

class DialogError {
  static void showError(BuildContext context, String error) {
    if (context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.l10n.error),
          content: Text(error),
          backgroundColor: Colors.red[100],
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.ok),
            ),
          ],
        ),
      );
    }
  }
}
