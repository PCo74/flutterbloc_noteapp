import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @rem_GENERAL.
  ///
  /// In en, this message translates to:
  /// **'❌'**
  String get rem_GENERAL;

  /// No description provided for @app_title.
  ///
  /// In en, this message translates to:
  /// **'Memo App'**
  String get app_title;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error!'**
  String get error;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @confirm_delete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this item?'**
  String get confirm_delete;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @required_value.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get required_value;

  /// No description provided for @rem_SEARCH_BAR.
  ///
  /// In en, this message translates to:
  /// **'❌'**
  String get rem_SEARCH_BAR;

  /// No description provided for @clear_search.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clear_search;

  /// No description provided for @filter_by_field.
  ///
  /// In en, this message translates to:
  /// **'Filter by field'**
  String get filter_by_field;

  /// No description provided for @filter_by_domain.
  ///
  /// In en, this message translates to:
  /// **'Filter by domain'**
  String get filter_by_domain;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @rem_MODEL_DOMAIN.
  ///
  /// In en, this message translates to:
  /// **'❌'**
  String get rem_MODEL_DOMAIN;

  /// No description provided for @new_domain.
  ///
  /// In en, this message translates to:
  /// **'New Domain'**
  String get new_domain;

  /// No description provided for @edit_domain.
  ///
  /// In en, this message translates to:
  /// **'Edit Domain'**
  String get edit_domain;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @icon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// No description provided for @pick_icon.
  ///
  /// In en, this message translates to:
  /// **'Pick icon'**
  String get pick_icon;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @pick_color.
  ///
  /// In en, this message translates to:
  /// **'Pick color'**
  String get pick_color;

  /// No description provided for @nb_domains.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Domain} other{Domains}}'**
  String nb_domains(int count);

  /// No description provided for @rem_MODEL_MEMO.
  ///
  /// In en, this message translates to:
  /// **'❌'**
  String get rem_MODEL_MEMO;

  /// No description provided for @new_memo.
  ///
  /// In en, this message translates to:
  /// **'New Memo'**
  String get new_memo;

  /// No description provided for @edit_memo.
  ///
  /// In en, this message translates to:
  /// **'Edit Memo'**
  String get edit_memo;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @release.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get release;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @nb_memos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Memo} other{Memos}}'**
  String nb_memos(int count);

  /// No description provided for @rem_SETTINGS_PAGE.
  ///
  /// In en, this message translates to:
  /// **'❌'**
  String get rem_SETTINGS_PAGE;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @nb_data_inserted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, zero{No data inserted} one{1 data inserted} other{{count} data inserted}}'**
  String nb_data_inserted(int count);

  /// No description provided for @rem_DATA_MANAGER.
  ///
  /// In en, this message translates to:
  /// **'❌'**
  String get rem_DATA_MANAGER;

  /// No description provided for @import_domains.
  ///
  /// In en, this message translates to:
  /// **'Import domains'**
  String get import_domains;

  /// No description provided for @import_memos.
  ///
  /// In en, this message translates to:
  /// **'Import memos'**
  String get import_memos;

  /// No description provided for @export_domains.
  ///
  /// In en, this message translates to:
  /// **'Export domains'**
  String get export_domains;

  /// No description provided for @export_memos.
  ///
  /// In en, this message translates to:
  /// **'Export memos'**
  String get export_memos;

  /// No description provided for @export_all_data.
  ///
  /// In en, this message translates to:
  /// **'Export all data'**
  String get export_all_data;

  /// No description provided for @import_all_data.
  ///
  /// In en, this message translates to:
  /// **'Import all data'**
  String get import_all_data;

  /// No description provided for @import_success.
  ///
  /// In en, this message translates to:
  /// **'Data imported successfully'**
  String get import_success;

  /// No description provided for @export_success.
  ///
  /// In en, this message translates to:
  /// **'Data exported successfully'**
  String get export_success;

  /// No description provided for @import_error.
  ///
  /// In en, this message translates to:
  /// **'Error importing data'**
  String get import_error;

  /// No description provided for @export_error.
  ///
  /// In en, this message translates to:
  /// **'Error exporting data'**
  String get export_error;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
