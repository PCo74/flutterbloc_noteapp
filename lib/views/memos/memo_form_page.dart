import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/memo_bloc.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/models/memo.dart';
import 'package:flutterbloc_noteapp/widgets/title_form.dart';

class MemoFormPage extends StatefulWidget {
  final Memo? memo;
  const MemoFormPage({super.key, this.memo});

  static Route route({Memo? memo}) =>
      MaterialPageRoute(builder: (_) => MemoFormPage(memo: memo));

  @override
  State<MemoFormPage> createState() => _MemoFormPageState();
}

class _MemoFormPageState extends State<MemoFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _releaseController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();
  final TextEditingController _ratingController = TextEditingController();
  final TextEditingController _domainIdController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _releaseController.dispose();
    _contentController.dispose();
    _linkController.dispose();
    _ratingController.dispose();
    _domainIdController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.memo != null) {
      _titleController.text = widget.memo!.title;
      _authorController.text = widget.memo!.author;
      _releaseController.text = widget.memo!.release.toString();
      _contentController.text = widget.memo!.content;
      _linkController.text = widget.memo!.link;
      _ratingController.text = widget.memo!.rating.toString();
      _domainIdController.text = widget.memo!.domainId.toString();
    } else {
      _releaseController.text = DateTime.now().year.toString();
      _ratingController.text = '0';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DomainBloc, DomainState>(
      builder: (context, domainState) {
        if (domainState is DomainLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (domainState is DomainListLoadSuccess) {
          return formPage(context, domainState.domains);
        }
        if (domainState is DomainLoadFailure) {
          return Center(child: Text(domainState.message));
        }
        if (domainState is DomainSaveFailure) {
          return Center(child: Text(domainState.message));
        }
        return const SizedBox();
      },
    );
  }

  Scaffold formPage(BuildContext context, List<Domain> domains) {
    final l10n = AppLocalizations.of(context)!;
    final isNew = widget.memo == null;
    return Scaffold(
      appBar: AppBar(
        title: TitleForm(text: l10n.nb_memo(1), isNew: isNew),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: '${l10n.title} *',
                  suffixIcon: IconButton(
                    onPressed: _titleController.clear,
                    icon: Icon(Icons.clear),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(
                  labelText: '${l10n.author} *',
                  suffixIcon: IconButton(
                    onPressed: _authorController.clear,
                    icon: Icon(Icons.clear),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _releaseController,
                decoration: InputDecoration(labelText: '${l10n.release} *'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  if (int.tryParse(value) == null || value.length != 4) {
                    return 'Please enter a valid 4-digit year';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _contentController,
                decoration: InputDecoration(
                  labelText: '${l10n.content} *',
                  suffixIcon: IconButton(
                    onPressed: _contentController.clear,
                    icon: Icon(Icons.clear),
                  ),
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _linkController,
                decoration: InputDecoration(
                  labelText: l10n.link,
                  suffixIcon: IconButton(
                    onPressed: _linkController.clear,
                    icon: Icon(Icons.clear),
                  ),
                ),
              ),
              /*TextFormField(
                controller: _ratingController,
                decoration: InputDecoration(labelText: l10n.rating),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  final rating = int.tryParse(value);
                  if (rating == null || rating < 0 || rating > 3) {
                    return 'Please enter a valid rating between 0 and 3';
                  }
                  return null;
                },
              ),*/
              Align(
                alignment: Alignment.centerLeft,
                child: Text(l10n.rating, textAlign: TextAlign.start),
              ),
              StarRating(ratingController: _ratingController),
              DropdownButtonFormField<int>(
                items: [
                  ...domains.map((domain) {
                    return DropdownMenuItem<int>(
                      value: domain.id,
                      child: Text(domain.name),
                    );
                  }),
                  DropdownMenuItem(value: -1, child: Text('?')),
                ],

                initialValue: int.tryParse(_domainIdController.text),
                /* domains.firstWhere(
                  (d) => d.id.toString() == _domainIdController.text,
                  orElse: () => -1,
                ),*/
                /*onChanged: (Domain? selectedDomain) {
                  _domainIdController.text =
                      selectedDomain?.id.toString() ?? '0';
                },*/
                onChanged: (value) {
                  _domainIdController.text = value.toString();
                },
                decoration: InputDecoration(labelText: l10n.nb_domain(1)),
              ),

              const SizedBox(height: 40),

              FloatingActionButton(
                tooltip: l10n.save,

                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Save memo logic here
                    final memo = Memo(
                      id: widget.memo?.id,
                      title: _titleController.text,
                      author: _authorController.text,
                      domainId: _domainIdController.text.isNotEmpty
                          ? int.parse(_domainIdController.text)
                          : 0,
                      link: _linkController.text,
                      rating: int.parse(_ratingController.text),
                      release: int.parse(_releaseController.text),
                      content: _contentController.text,
                    );
                    BlocProvider.of<MemoBloc>(
                      context,
                    ).add(MemoSaveRequested(memo));

                    Navigator.pop(context);
                  }
                },
                child: Icon(Icons.save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StarRating extends StatefulWidget {
  const StarRating({
    super.key,
    required TextEditingController ratingController,
  }) : _ratingController = ratingController;

  final TextEditingController _ratingController;

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  @override
  Widget build(BuildContext context) {
    return SegmentedButton<int>(
      selected: {int.tryParse(widget._ratingController.text) ?? 0},
      onSelectionChanged: (Set<int> value) {
        widget._ratingController.text = value.first.toString();
        setState(() {});
      },
      segments: [
        //for (int i = 0; i <= 3; i++)
        for (int i in [0, 1, 2, 3])
          ButtonSegment<int>(
            value: i,
            label: Text(i.toString()),
            icon: Icon(Icons.star),
          ),
      ],
    );
  }
}
