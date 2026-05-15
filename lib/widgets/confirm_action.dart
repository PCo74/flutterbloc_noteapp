import 'package:flutter/material.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';

class ConfirmAction extends StatelessWidget {
  const ConfirmAction({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.warning),
      content: Text(l10n.confirm_delete),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.ok),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
