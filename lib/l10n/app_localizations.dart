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

  /// The save button label
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// The search button label
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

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
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Validation message for required fields
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get required_value;

  /// Validation message to enter a title
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get enter_title;

  /// Validation message to enter an author
  ///
  /// In en, this message translates to:
  /// **'Please enter an author'**
  String get enter_author;

  /// No description provided for @model_domain.
  ///
  /// In en, this message translates to:
  /// **'=========='**
  String get model_domain;

  /// The domain label
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Domain} other{Domains}}'**
  String nb_domain(int count);

  /// Label for creating a new domain
  ///
  /// In en, this message translates to:
  /// **'New Domain'**
  String get new_domain;

  /// Label for editing a domain
  ///
  /// In en, this message translates to:
  /// **'Edit Domain'**
  String get edit_domain;

  /// The name label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Validation message to enter a name
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get enter_name;

  /// The icon label
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// Validation message to enter an icon
  ///
  /// In en, this message translates to:
  /// **'Please enter an icon'**
  String get enter_icon;

  /// The color label
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// Validation message to enter a color
  ///
  /// In en, this message translates to:
  /// **'Please enter a color'**
  String get enter_color;

  /// No description provided for @model_memo.
  ///
  /// In en, this message translates to:
  /// **'model memo'**
  String get model_memo;

  /// The memo label
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Memo} other{Memos}}'**
  String nb_memo(int count);

  /// Label for creating a new memo
  ///
  /// In en, this message translates to:
  /// **'New Memo'**
  String get new_memo;

  /// Label for editing a memo
  ///
  /// In en, this message translates to:
  /// **'Edit Memo'**
  String get edit_memo;

  /// The title label
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// The author label
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// The release label
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get release;

  /// The content label
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// The link label
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// The rating label
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// The settings label
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;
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
