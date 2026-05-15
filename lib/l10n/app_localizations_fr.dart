// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get save => 'Sauvegarder';

  @override
  String get search => 'Rechercher...';

  @override
  String get warning => 'Avertissement';

  @override
  String get confirm_delete =>
      'Êtes-vous sûr de vouloir supprimer cet élément ?';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annuler';

  @override
  String get required_value => 'Ce champ est requis';

  @override
  String get enter_title => 'Veuillez entrer un titre';

  @override
  String get enter_author => 'Veuillez entrer un auteur';

  @override
  String get model_domain => '==========';

  @override
  String nb_domain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Domaines',
      one: 'Domaine',
    );
    return '$_temp0';
  }

  @override
  String get new_domain => 'Créer un domaine';

  @override
  String get edit_domain => 'Modifier un domaine';

  @override
  String get name => 'Nom';

  @override
  String get enter_name => 'Veuillez entrer un nom';

  @override
  String get icon => 'Icône';

  @override
  String get enter_icon => 'Veuillez entrer une icône';

  @override
  String get color => 'Couleur';

  @override
  String get enter_color => 'Veuillez entrer une couleur';

  @override
  String get model_memo => 'model memo';

  @override
  String nb_memo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mémos',
      one: 'Mémo',
    );
    return '$_temp0';
  }

  @override
  String get new_memo => 'Nouveau Mémo';

  @override
  String get edit_memo => 'Édition Mémo';

  @override
  String get title => 'Titre';

  @override
  String get author => 'Auteur';

  @override
  String get release => 'Version';

  @override
  String get content => 'Contenu';

  @override
  String get link => 'Lien';

  @override
  String get rating => 'Note';

  @override
  String get settings => 'Paramètres';
}
