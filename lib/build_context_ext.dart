// https://stackoverflow.com/questions/56675248/applocalizations-without-calling-ofcontext-every-time
import 'package:flutter/material.dart';
import 'package:flutterbloc_noteapp/l10n/app_localizations.dart';

extension BuildContextExt on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}