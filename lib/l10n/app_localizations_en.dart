// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get rem_GENERAL => '❌';

  @override
  String get app_title => 'Memo App';

  @override
  String get save => 'Save';

  @override
  String get search => 'Search...';

  @override
  String get error => 'Error!';

  @override
  String get warning => 'Warning';

  @override
  String get confirm_delete => 'Are you sure you want to delete this item?';

  @override
  String get ok => 'Ok';

  @override
  String get cancel => 'Cancel';

  @override
  String get required_value => 'This field is required';

  @override
  String get rem_SEARCH_BAR => '❌';

  @override
  String get clear_search => 'Clear search';

  @override
  String get filter_by_field => 'Filter by field';

  @override
  String get filter_by_domain => 'Filter by domain';

  @override
  String get all => 'All';

  @override
  String get rem_MODEL_DOMAIN => '❌';

  @override
  String get new_domain => 'New Domain';

  @override
  String get edit_domain => 'Edit Domain';

  @override
  String get name => 'Name';

  @override
  String get icon => 'Icon';

  @override
  String get pick_icon => 'Pick icon';

  @override
  String get color => 'Color';

  @override
  String get pick_color => 'Pick color';

  @override
  String nb_domains(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Domains',
      one: 'Domain',
    );
    return '$_temp0';
  }

  @override
  String get rem_MODEL_MEMO => '❌';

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
  String nb_memos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memos',
      one: 'Memo',
    );
    return '$_temp0';
  }

  @override
  String get rem_SETTINGS_PAGE => '❌';

  @override
  String get settings => 'Settings';

  @override
  String nb_data_inserted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count data inserted',
      one: '1 data inserted',
      zero: 'No data inserted',
    );
    return '$_temp0';
  }

  @override
  String get rem_DATA_MANAGER => '❌';

  @override
  String get import_domains => 'Import domains';

  @override
  String get import_memos => 'Import memos';

  @override
  String get export_domains => 'Export domains';

  @override
  String get export_memos => 'Export memos';

  @override
  String get export_all_data => 'Export all data';

  @override
  String get import_all_data => 'Import all data';

  @override
  String get import_success => 'Data imported successfully';

  @override
  String get export_success => 'Data exported successfully';

  @override
  String get import_error => 'Error importing data';

  @override
  String get export_error => 'Error exporting data';
}
