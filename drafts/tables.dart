 class Tables {
  static String noteTableName = "notes";

  static String noteTable = '''
   CREATE TABLE IF NOT EXISTS $noteTableName(
   noteId INTEGER PRIMARY KEY AUTOINCREMENT,
   title TEXT,
   year INTEGER,
   content TEXT,
   link TEXT
   )''';
 }