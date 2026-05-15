//import 'package:sqflite/sqflite.dart';

//late final Database dbInstance;
import 'package:flutter/material.dart';

class Constants {
  static const String appTitle = 'Flutter BLoC Note App';
  
  static const String memoTable = 'memos';
  static const String domainTable = 'domains';

  static TextStyle inputStyle = TextStyle(color: Colors.green);
  static TextStyle titleStyle = TextStyle(backgroundColor: Colors.yellow[100]);
  static Color defaultBackgroundColor = Colors.blue[200]!;

  static const String defaultIcon = '''{"name": "question_mark", "codePoint": "984405", "fontFamily": "MaterialIcons", "pack": "material"}''';
  static const int defaultColor = 4284513675;
}
