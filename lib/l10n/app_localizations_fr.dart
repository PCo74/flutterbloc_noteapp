// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get rem_GENERAL => '❌';

  @override
  String get app_title => 'Memo App';

  @override
  String get save => 'Enregistrer';

  @override
  String get search => 'Rechercher...';

  @override
  String get error => 'Erreur !';

  @override
  String get warning => 'Avertissement';

  @override
  String get confirm_delete =>
      'Êtes-vous sûr de vouloir supprimer cet élément ?';

  @override
  String get ok => 'Ok';

  @override
  String get cancel => 'Annuler';

  @override
  String get required_value => 'Ce champ est requis';

  @override
  String get rem_SEARCH_BAR => '❌';

  @override
  String get clear_search => 'Effacer la recherche';

  @override
  String get filter_by_field => 'Filtrer par champ';

  @override
  String get filter_by_domain => 'Filtrer par domaine';

  @override
  String get all => 'Tous';

  @override
  String get rem_MODEL_DOMAIN => '❌';

  @override
  String get new_domain => 'Nouveau Domaine';

  @override
  String get edit_domain => 'Modifier Domaine';

  @override
  String get name => 'Nom';

  @override
  String get icon => 'Icone';

  @override
  String get pick_icon => 'Choisir l\'icone';

  @override
  String get color => 'Couleur';

  @override
  String get pick_color => 'Choisir la couleur';

  @override
  String nb_domains(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Domaines',
      one: 'Domaine',
    );
    return '$_temp0';
  }

  @override
  String get rem_MODEL_MEMO => '❌';

  @override
  String get new_memo => 'Nouveau Memo';

  @override
  String get edit_memo => 'Modifier Memo';

  @override
  String get title => 'Titre';

  @override
  String get author => 'Auteur';

  @override
  String get release => 'Sortie';

  @override
  String get content => 'Contenu';

  @override
  String get link => 'Lien';

  @override
  String get rating => 'Évaluation';

  @override
  String nb_memos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mémos',
      one: 'Mémo',
    );
    return '$_temp0';
  }

  @override
  String get rem_SETTINGS_PAGE => '❌';

  @override
  String get settings => 'Paramètres';

  @override
  String nb_data_inserted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count données insérées',
      one: '1 donnée insérée',
      zero: 'Aucune donnée insérée',
    );
    return '$_temp0';
  }

  @override
  String get rem_DATA_MANAGER => '❌';

  @override
  String get import_domains => 'Importer des domaines';

  @override
  String get import_memos => 'Importer des memos';

  @override
  String get export_domains => 'Exporter des domaines';

  @override
  String get export_memos => 'Exporter des memos';

  @override
  String get export_all_data => 'Exporter toutes les données';

  @override
  String get import_all_data => 'Importer toutes les données';

  @override
  String get import_success => 'Données importées avec succès';

  @override
  String get export_success => 'Données exportées avec succès';

  @override
  String get import_error => 'Erreur lors de l\'importation des données';

  @override
  String get export_error => 'Erreur lors de l\'exportation des données';
}
