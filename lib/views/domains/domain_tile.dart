import 'package:flutter/material.dart';
import 'package:flutter_iconpicker/Models/icon_picker_icon.dart';
import 'package:flutterbloc_noteapp/views/domains/domain_form_page.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/widgets/picker_icon/icon_picker_icon_mapper.dart';

class DomainTile extends StatelessWidget {
  final Domain domain;

  const DomainTile({super.key, required this.domain});

  @override
  Widget build(BuildContext context) {
    IconPickerIcon iconPicker = IconPickerIconMapper.fromJson(domain.icon);
    return ListTile(
      leading: Icon(
        iconPicker.data,
        color: Color(domain.color),
      ), 
      title: Text(
        domain.name,
        //style: Constants.titleStyle,
        style: Theme.of(context).textTheme.labelLarge
      ),
      //subtitle: Text(domain.codePoint.toString()),
      onTap: () {
        Navigator.push(context, DomainFormPage.route(domain: domain));
      },
    );
  }
}
