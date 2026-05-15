// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get save => 'Save';

  @override
  String get search => 'Search...';

  @override
  String get warning => 'Warning';

  @override
  String get confirm_delete => 'Are you sure you want to delete this item?';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get required_value => 'This field is required';

  @override
  String get enter_title => 'Please enter a title';

  @override
  String get enter_author => 'Please enter an author';

  @override
  String get model_domain => '==========';

  @override
  String nb_domain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Domains',
      one: 'Domain',
    );
    return '$_temp0';
  }

  @override
  String get new_domain => 'New Domain';

  @override
  String get edit_domain => 'Edit Domain';

  @override
  String get name => 'Name';

  @override
  String get enter_name => 'Please enter a name';

  @override
  String get icon => 'Icon';

  @override
  String get enter_icon => 'Please enter an icon';

  @override
  String get color => 'Color';

  @override
  String get enter_color => 'Please enter a color';

  @override
  String get model_memo => 'model memo';

  @override
  String nb_memo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memos',
      one: 'Memo',
    );
    return '$_temp0';
  }

  @override
  String get new_memo => 'New Memo';

  @override
  String get edit_memo => 'Edit Memo';

  @override
  String get title => 'Title';

  @override
  String get author => 'Author';

  @override
  String get release => 'Release';

  @override
  String get content => 'Content';

  @override
  String get link => 'Link';

  @override
  String get rating => 'Rating';

  @override
  String get settings => 'Settings';
}
