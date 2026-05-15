import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/constants.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';

class SearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    required this.searchParams,
    required this.domains,
  });

  final SearchParams searchParams;
  final List<Domain> domains;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  State<SearchAppBar> createState() => _SearchAppBarState();
}

class _SearchAppBarState extends State<SearchAppBar> {
  final TextEditingController _searchTextController = TextEditingController();
  final TextEditingController _searchFieldController = TextEditingController();
  final TextEditingController _searchDomainIdController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchTextController.text = widget.searchParams.text;
    _searchFieldController.text = widget.searchParams.field;
    _searchDomainIdController.text = widget.searchParams.domainId.toString();
  }

  @override
  void dispose() {
    _searchTextController.dispose();
    _searchFieldController.dispose();
    _searchDomainIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final fieldItems = {
      'title': l10n.title,
      'author': l10n.author,
      'release': l10n.release,
      'content': l10n.content,
      'link': l10n.link,
      'rating': l10n.rating,
    };
    final bloc = context.read<MemoBloc>();
    return AppBar(
      //title: const Text("Culture Mémos"),
      backgroundColor: Constants.defaultBackgroundColor,
      actions: /*,
      child: Container(
        color: Theme.of(context).primaryColorLight,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: */ [
        Expanded(
          child: TextField(
            enableInteractiveSelection: false,
            textAlignVertical: TextAlignVertical.center,
            controller: _searchTextController,
            onChanged: (value) {
              _searchTextController.text = value;
              final params = (bloc.state as MemoListLoadSuccess).searchParams
                  .copyWith(text: value);
              bloc.add(MemoSearchChanged(params));
            },
            decoration: InputDecoration(
              hintText: l10n.search,
              prefixIcon: Icon(Icons.search, color: Colors.white),
              border: InputBorder.none,
              hintStyle: TextStyle(color: Colors.white),
              /*suffixIcon: IconButton(
                onPressed: _searchTextController.clear,
                icon: Icon(Icons.clear),
              ),*/
            ),
          ),
        ),
        IconButton(
          tooltip: 'Clear search',
          onPressed: () {
            setState(() {
              _searchTextController.clear();
              final params = (bloc.state as MemoListLoadSuccess).searchParams
                  .copyWith(text: '');
              bloc.add(MemoSearchChanged(params));
            });
          },
          icon: const Icon(
            Icons.clear_outlined,
            color: Colors.white,
            size: 18.0,
          ),
        ),

        DropdownButton<String>(
          padding: EdgeInsets.symmetric(horizontal: 5),
          value: _searchFieldController.text,
          //dropdownColor: Colors.blue[100],
          onChanged: (fieldValue) {
            setState(() {
              _searchFieldController.text = fieldValue!;
              final params = (bloc.state as MemoListLoadSuccess).searchParams
                  .copyWith(field: fieldValue);
              bloc.add(MemoSearchChanged(params));
            });
          },
          items: fieldItems.entries.map((entry) {
            return DropdownMenuItem<String>(
              value: entry.key,
              child: Text(entry.value),
            );
          }).toList(),
        ),
        Tooltip(
          message: 'Filter by domain',
          child: DropdownButton<int>(
            

            //REF https://stackoverflow.com/questions/74129148/how-to-have-a-extra-dropdown-menu-item-in-the-dropdown-button-flutter
            items: [
              ...widget.domains.map((domain) {
                return DropdownMenuItem<int>(
                  // width ???
                  value: domain.id,
                  child: Text(domain.name),
                );
              }),
              DropdownMenuItem(value: -1, child: Text('*')),
            ],
            value:
                int.tryParse(_searchDomainIdController.text) ??
                widget.domains.first.id,
            onChanged: (int? selectedDomainId) {
              setState(() {
                _searchDomainIdController.text =
                    selectedDomainId?.toString() ?? '-1';
                final params = (bloc.state as MemoListLoadSuccess).searchParams
                    .copyWith(domainId: selectedDomainId ?? -1);
                bloc.add(MemoSearchChanged(params));
              });
            },
          ),
        ),
      ],
    );
  }
}
