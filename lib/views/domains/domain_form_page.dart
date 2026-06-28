import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloc_noteapp/blocs/domain_bloc.dart';
import 'package:flutterbloc_noteapp/constants.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/widgets/picker_color/picker_color_dialog.dart';
import 'package:flutterbloc_noteapp/widgets/picker_icon/icon_picker_icon_dialog.dart';
import 'package:flutterbloc_noteapp/widgets/picker_icon/icon_picker_icon_mapper.dart';
import 'package:flutterbloc_noteapp/widgets/title_form.dart';

class DomainFormPage extends StatefulWidget {
  final Domain? domain;
  const DomainFormPage({super.key, this.domain});

  static Route route({Domain? domain}) =>
      MaterialPageRoute(builder: (_) => DomainFormPage(domain: domain));

  @override
  State<DomainFormPage> createState() => _DomainFormPageState();
}

class _DomainFormPageState extends State<DomainFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _iconController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _iconController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.domain != null) {
      _nameController.text = widget.domain!.name;
      _iconController.text = widget.domain!.icon;
      _colorController.text = widget.domain!.color.toString();
    } else {
      _iconController.text = Constants.defaultIcon;
      _colorController.text = Constants.defaultColor.toString();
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
    final isNew = widget.domain == null;
    return Scaffold(
      appBar: AppBar(
        title: TitleForm(text: l10n.nb_domains(1), isNew: isNew),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: l10n.name),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _iconController,
                style: TextStyle(color: Colors.transparent),
                canRequestFocus: false,
                readOnly: true,
                onTap: () {
                  // Open icon picker dialog and set the selected icon to the controller
                  pickIcon(
                    context,
                    IconPickerIconMapper.fromJson(_iconController.text),
                  ).then((selectedIcon) {
                    if (selectedIcon != null) {
                      setState(() {
                        _iconController.text = selectedIcon;
                      });
                    }
                  });
                },
                decoration: InputDecoration(
                  labelText: l10n.icon,
                  suffixIcon: Icon(
                    IconPickerIconMapper.fromJson(_iconController.text).data,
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
                controller: _colorController,
                style: TextStyle(color: Colors.transparent),
                canRequestFocus: false,
                readOnly: true,
                onTap: () {
                  // Open color picker dialog and set the selected color to the controller
                  pickColor(context, int.parse(_colorController.text)).then((
                    selectedColor,
                  ) {
                    if (selectedColor != null) {
                      setState(() {
                        _colorController.text = selectedColor.toString();
                      });
                    }
                  });
                },
                decoration: InputDecoration(
                  labelText: l10n.color,

                  suffixIcon: CircleAvatar(
                    backgroundColor: Color(int.parse(_colorController.text)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.required_value;
                  }
                  return null;
                },
              ),

              const SizedBox(height: 40),
              FloatingActionButton(
                tooltip: l10n.save,

                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Save domain logic here
                    final domain = Domain(
                      id: widget.domain?.id,
                      name: _nameController.text,
                      icon: _iconController.text.isNotEmpty
                          ? _iconController.text
                          : Constants.defaultIcon,
                      color: _colorController.text.isNotEmpty
                          ? int.parse(_colorController.text)
                          : Constants.defaultColor,
                    );

                    BlocProvider.of<DomainBloc>(
                      context,
                    ).add(DomainSaveRequested(domain));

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
