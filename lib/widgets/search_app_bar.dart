import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';

enum DomainFilter {
  all(-2),
  withoutDomain(-1);

  final int value;
  const DomainFilter([this.value = -2]);
}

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
    //final l10n = AppLocalizations.of(context)!;
    final fieldItems = {
      'title': context.l10n.title,
      'author': context.l10n.author,
      'release': context.l10n.release,
      'content': context.l10n.content,
      'link': context.l10n.link,
      'rating': context.l10n.rating,
    };
    final bloc = context.read<MemoBloc>();
    return AppBar(
      backgroundColor: ThemeData.light().primaryColor,
      actions: [
        Expanded(
          child: TextField(
            style: TextStyle(color: Colors.white),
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
              hintText: context.l10n.search,
              prefixIcon: Icon(Icons.search, color: Colors.white),
              border: InputBorder.none,
              hintStyle: TextStyle(color: Colors.white),
            ),
          ),
        ),
        IconButton(
          tooltip: context.l10n.clear_search,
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

        Tooltip(
          message: context.l10n.filter_by_field,
          child: DropdownButton<String>(
            padding: EdgeInsets.symmetric(horizontal: 5),
            style: TextStyle(color: Colors.white),
            dropdownColor: ThemeData.light().primaryColor,
            value: _searchFieldController.text,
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
        ),
        Tooltip(
          message: context.l10n.filter_by_domain,
          child: DropdownButton<int>(
            style: TextStyle(color: Colors.white),
            dropdownColor: ThemeData.light().primaryColor,
            //REF https://stackoverflow.com/questions/74129148/how-to-have-a-extra-dropdown-menu-item-in-the-dropdown-button-flutter
            items: [
              ...widget.domains.map((domain) {
                return DropdownMenuItem<int>(
                  // width ???
                  value: domain.id,
                  child: Text(domain.name),
                );
              }),
              DropdownMenuItem(
                value: DomainFilter.withoutDomain.value,
                child: Text('?'),
              ),
              DropdownMenuItem(
                value: DomainFilter.all.value,
                child: Text(context.l10n.all),
              ),
            ],
            value:
                int.tryParse(_searchDomainIdController.text) ??
                widget.domains.first.id,
            onChanged: (int? selectedDomainId) {
              setState(() {
                _searchDomainIdController.text = selectedDomainId.toString();
                final params = (bloc.state as MemoListLoadSuccess).searchParams
                    .copyWith(domainId: selectedDomainId);
                bloc.add(MemoSearchChanged(params));
              });
            },
          ),
        ),
      ],
    );
  }
}
