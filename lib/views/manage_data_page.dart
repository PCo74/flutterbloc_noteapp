import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/data/domain_repository.dart';
import 'package:flutterbloc_noteapp/data/data_csv.dart';
import 'package:flutterbloc_noteapp/data/memo_repository.dart';
import 'package:flutterbloc_noteapp/data/repository.dart';
import 'package:flutterbloc_noteapp/models/base_model.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/models/memo.dart';

class ManageDataPage extends StatelessWidget {
  final VoidCallback onResetDone;
  final VoidCallback onResetDoneMemo;
  final VoidCallback onResetDoneDomain;

  const ManageDataPage({
    super.key,
    required this.onResetDone,
    required this.onResetDoneMemo,
    required this.onResetDoneDomain,
  });

  @override
  Widget build(BuildContext context) {
    final buttonTextStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.bold,
    );
    ButtonStyle buttonStyle = ButtonStyle(
      padding: WidgetStateProperty.all(EdgeInsets.all(16.0)),
      fixedSize: WidgetStateProperty.all(Size(200, 50)),
      backgroundColor: WidgetStateProperty.all(Colors.lightBlue),
      foregroundColor: WidgetStateProperty.all(Colors.white),
      textStyle: WidgetStateProperty.all(buttonTextStyle),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
    );
    int nbImported = 0;
    return Scaffold(
      appBar: AppBar(title: Text('Manage Data')),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16.0),
            child: ElevatedButton(
              //icon: Icon(Icons.file_upload),
              style: buttonStyle,
              onPressed: () async {
                var domainRepo = context.read<DomainRepository>();
                var dataCsv = DataCsv<Domain>(
                  fromMap: domainRepo.fromMap,
                  //filename: 'xdomains.csv',
                  //filename: 'domains_bad_data.csv',
                  //filename: 'domains_no_headers.csv',
                  //filename: 'domains_insufficient_data.csv',
                  filename: 'domains.csv',
                  csvHeaders: Domain.csvHeaders,
                );
                List<Domain> domains = [];
                try {
                  domains = await dataCsv.loadCsvToList();
                } on Exception catch (e) {
                  if (context.mounted) {
                    showCsvError(context, e.toString());
                  }
                  return;
                }

                if (context.mounted) {
                  nbImported = await importTableData<Domain>(
                    context,
                    domainRepo,
                    'domains',
                    'name',
                    domains,
                  );
                }
                if (nbImported > 0) {
                  if (context.mounted) {
                    context.read<DomainBloc>().add(DomainListRequested());
                  }
                  onResetDoneDomain();
                }
              },
              child: Text('Insert Data'),
            ),
          ),
          Container(
            margin: EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: buttonStyle,
              onPressed: () async {
                var memoRepo = context.read<MemoRepository>();
                var dataCsv = DataCsv<Memo>(
                  fromMap: memoRepo.fromMap,
                  filename: 'memos.csv',
                  csvHeaders: Memo.csvHeaders,
                );
                List<Memo> memos = [];
                try {
                  memos = await dataCsv.loadCsvToList();
                } on Exception catch (e) {
                  if (context.mounted) {
                    showCsvError(context, e.toString());
                  }
                  return;
                }
                if (context.mounted) {
                  nbImported = await importTableData<Memo>(
                    context,
                    memoRepo,
                    'memos',
                    'title',
                    memos,
                  );
                }
                if (nbImported > 0) {
                  if (context.mounted) {
                    context.read<MemoBloc>().add(MemoListRequested());
                  }
                  onResetDoneMemo();
                }
              },
              child: Text('Load Memos'),
            ),
          ),
          Container(
            margin: EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                //factor += 0.5;
                onResetDoneMemo();
              },
              child: Text('Resize Font'),
            ),
          ),
        ],
      ),
    );
  }

  void showCsvError(BuildContext context, String error) {
    if (context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error loading CSV'),
          content: Text(error),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<int> importTableData<T extends BaseModel>(
    BuildContext context,
    Repository repository,
    String tablename,
    String fieldname,
    List<T> list,
  ) async {
    String message = '';
    int nbImported = 0;
    try {
      nbImported = await repository.import(list, fieldname);
    } on Exception catch (e) {
      nbImported = -1;
      message = 'Error inserting data: ${e.toString()}';
    }
    if (context.mounted) {
      switch (nbImported) {
        case -1:
          break;
        case 0:
          message = 'No new data to insert';
          break;
        default:
          message = '$nbImported data inserted successfully';
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
    return nbImported;
  }
}
