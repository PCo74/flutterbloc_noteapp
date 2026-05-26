import 'package:flutter/material.dart';
import 'package:flutter_iconpicker/Models/configuration.dart';
import 'package:flutter_iconpicker/flutter_iconpicker.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';
//import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';
import 'package:flutterbloc_noteapp/widgets/picker_icon/icon_picker_icon_ext.dart';

Future<String?> pickIcon(BuildContext context, IconPickerIcon currentIconPicker) async {
    //final l10n = AppLocalizations.of(context)!;
    IconPickerIcon? iconPicker = await showIconPicker(
      context,
      configuration: SinglePickerConfiguration(
        title: Text(context.l10n.pick_icon),
        preSelected: currentIconPicker,
        searchHintText: context.l10n.search,
        closeChild: Icon(Icons.cancel),
        //closeChild: Text('Fermer'),
        showTooltips: true,
        iconPickerShape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        iconPackModes: [IconPack.material],
        searchComparator: (String search, IconPickerIcon icon) =>
            search
                .toLowerCase()
                .contains(icon.name.replaceAll('_', ' ').toLowerCase()) ||
            icon.name.toLowerCase().contains(search.toLowerCase()),
      ),
    );
    if (iconPicker != null) {
      return iconPicker.toJson();
    } 
    return null;
  }