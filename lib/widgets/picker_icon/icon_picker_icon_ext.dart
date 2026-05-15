import 'dart:convert';
import 'package:flutter_iconpicker/Models/icon_picker_icon.dart';

extension IconPickerIconExt on IconPickerIcon {
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'codePoint': data.codePoint.toString(),
      'fontFamily': data.fontFamily,
      'pack': pack,
    };
  }

  String toJson() {
    return json.encode(toMap());
  }
}
