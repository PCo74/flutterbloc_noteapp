import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';
//import 'package:flutterbloc_noteapp/constants.dart';
import 'package:flutterbloc_noteapp/views/memos/memo_form_page.dart';
import 'package:flutterbloc_noteapp/views/memos/memo_tile.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/widgets/app_bar_zoom.dart';
import 'package:flutterbloc_noteapp/widgets/confirm_action.dart';
import 'package:flutterbloc_noteapp/widgets/search_app_bar.dart';

class MemoListPage extends StatelessWidget {
  const MemoListPage({required this.changeSizeFont, super.key});

  final void Function(bool) changeSizeFont;

  //static Route route() => MaterialPageRoute(builder: (_) => MemoListPage());

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DomainBloc, DomainState>(
      builder: (context, domainState) {
        if (domainState is DomainLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (domainState is DomainLoadFailure) {
          return Center(child: Text(domainState.message));
        }
        if (domainState is DomainListLoadSuccess) {
          return BlocBuilder<MemoBloc, MemoState>(
            builder: (context, memoState) {
              if (memoState is MemoLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (memoState is MemoListLoadSuccess) {
                return searchInMemoList(
                  memoState,
                  domainState.domains,
                  context,
                );
              }
              if (memoState is MemoLoadFailure) {
                return Center(child: Text(memoState.message));
              }
              return const SizedBox();
            },
          );
        }
        return const SizedBox();
      },
    );
  }

  Scaffold searchInMemoList(
    MemoListLoadSuccess memoState,
    List<Domain> domains,
    BuildContext context,
  ) {
    return Scaffold(
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBarZoom(changeSizeFont: changeSizeFont, title: context.l10n.nb_memos(9)),
      body: Column(
        children: [
          SearchAppBar(searchParams: memoState.searchParams, domains: domains),
          Expanded(child: memosListView(memoState, domains, context)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: UniqueKey(),
        onPressed: () => Navigator.push(context, MemoFormPage.route()),
        child: const Icon(Icons.add),
      ),
    );
  }

  ListView memosListView(
    dynamic memoState,
    List<Domain> domains,
    BuildContext context,
  ) {
    return ListView.builder(
      itemCount: memoState.memos.length,
      itemBuilder: (_, index) {
        final memo = memoState.memos[index];
        final firstDomain = domains.firstWhere(
          (domain) => domain.id == memo.domainId,
          orElse: () => Domain(
            id: 0,
            name: 'Unknown?',
            /*icon: Constants.defaultIcon,
            color: Constants.defaultColor,*/
          ),
        );
        return Dismissible(
          key: Key(memo.id.toString()),

          // Source - https://stackoverflow.com/a/55777676
          // Posted by flarkmarup, modified by community. See post 'Timeline' for change history
          // Retrieved 2026-04-08, License - CC BY-SA 4.0
          confirmDismiss: (DismissDirection direction) async {
            return await showDialog(
              context: context,
              builder: (BuildContext context) {
                return ConfirmAction();
              },
            );
          },
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.redAccent,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Icon(Icons.delete_forever, color: Colors.white),
          ),
          onDismissed: (direction) {
            context.read<MemoBloc>().add(
              MemoDeleteRequested(memoState.memos[index].id!),
            );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('dismissed')));
          },
          child: MemoTile(memo: memo, domain: firstDomain),
        );
      },
    );
  }
}
