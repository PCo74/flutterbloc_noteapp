import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';
import 'package:flutterbloc_noteapp/views/domains/domain_form_page.dart';
import 'package:flutterbloc_noteapp/views/domains/domain_tile.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/widgets/app_bar_zoom.dart';
import 'package:flutterbloc_noteapp/widgets/confirm_action.dart';

class DomainListPage extends StatelessWidget {
  final void Function(bool) changeSizeFont;
  
  const DomainListPage({super.key, required this.changeSizeFont});

  //static Route route() => MaterialPageRoute(builder: (_) => DomainListPage());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarZoom(changeSizeFont: changeSizeFont, title: context.l10n.nb_domains(9)),
      body: BlocBuilder<DomainBloc, DomainState>(
        builder: (context, state) {
          if (state is DomainLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DomainListLoadSuccess) {
            return domainsListView(state, context);
          }

          if (state is DomainLoadFailure) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: UniqueKey(),
        onPressed: () => Navigator.push(context, DomainFormPage.route()),
        child: const Icon(Icons.add),
      ),
    );
  }

  ListView domainsListView(DomainListLoadSuccess state, BuildContext context) {
    return ListView.builder(
      itemCount: state.domains.length,
      itemBuilder: (_, index) {
        final domain = state.domains[index];
        return Dismissible(
          key: Key(domain.id.toString()),
          confirmDismiss: (DismissDirection direction) async {
            return await showDialog(
              context: context,
              builder: (BuildContext context) {
                return ConfirmAction();
              },
            );
          },
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            BlocProvider.of<DomainBloc>(
              context,
            ).add(DomainDeleteRequested(state.domains[index].id!));        
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Domaine "${domain.name}" supprimé')),
            );
            BlocProvider.of<MemoBloc>(
              context,
            ).add(MemoListRequested());
          },
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Icon(Icons.delete_forever, color: Colors.white),
          ),
          child: DomainTile(domain: domain),
        );
      },
    );
  }
}
