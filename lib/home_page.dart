import 'package:flutter/material.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';
import 'package:flutterbloc_noteapp/constants.dart';
import 'package:flutterbloc_noteapp/views/domains/domain_list_page.dart';
import 'package:flutterbloc_noteapp/views/manage_data_page.dart';
import 'package:flutterbloc_noteapp/views/memos/memo_list_page.dart';

class HomePage extends StatefulWidget {
  final void Function(bool) changeSizeFont;
  const HomePage({super.key, required this.changeSizeFont});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  List<StatelessWidget> get _pages => [
    MemoListPage(changeSizeFont: widget.changeSizeFont),
    DomainListPage(changeSizeFont: widget.changeSizeFont),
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
    //final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Constants.defaultBackgroundColor,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: navItems,
      ),
    );
  }

  //AppLocalizations get l10n => AppLocalizations.of(context)!;

  List<BottomNavigationBarItem> get navItems => [
        BottomNavigationBarItem(
          icon: Icon(Icons.memory),
          label: context.l10n.nb_memo(2),
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.domain),
          label: context.l10n.nb_domain(2),
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: context.l10n.settings,
        ),
      ];
}
