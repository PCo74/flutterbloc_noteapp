import 'package:flutter/material.dart';
import 'package:flutterbloc_noteapp/constants.dart';
import 'package:flutterbloc_noteapp/views/domains/domain_list_page.dart';
import 'package:flutterbloc_noteapp/views/manage_data_page.dart';
import 'package:flutterbloc_noteapp/views/memos/memo_list_page.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';

class HomePage extends StatefulWidget {
  //final void Function(bool) setState;
  final void Function(bool) changeSizeFont;
  const HomePage({super.key, required this.changeSizeFont});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  List<StatelessWidget> get _pages => [
    const MemoListPage(),
    const DomainListPage(),
    ManageDataPage(
      onResetDone: () {
        setState(() => _currentIndex = 0);
      },
      onResetDoneMemo: () {
        setState(() => _currentIndex = 0);
      },
      onResetDoneDomain: () {
        setState(() => _currentIndex = 1);
      },
    ),
    Container(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Constants.defaultBackgroundColor,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          switch (index) {
            case 3:
              widget.changeSizeFont(true);
              break;
              case 4:
              widget.changeSizeFont(false);
            default:
            setState(() => _currentIndex = index);
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.memory),
            label: l10n.nb_memo(99),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.domain),
            label: l10n.nb_domain(99),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: l10n.settings,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.zoom_in),
            label: l10n.settings,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.zoom_out),
            label: l10n.settings,
          ),
        ],
      ),
    );
  }
}
