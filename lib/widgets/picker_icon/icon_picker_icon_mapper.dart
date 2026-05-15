import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_iconpicker/Models/icon_picker_icon.dart';

class IconPickerIconMapper {
  
  static IconPickerIcon fromMap(Map<String, dynamic> map) {
    return IconPickerIcon(
      data: IconData(
        int.parse(map['codePoint']),
        fontFamily: map['fontFamily'],
      ),
      name: map['name'],
      pack: map['pack'],
    );
  }

  static IconPickerIcon fromJson(String jsonStr) {
    final Map<String, dynamic> map = json.decode(jsonStr);
    return fromMap(map);
  }
}
