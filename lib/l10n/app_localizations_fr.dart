// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Planificateur de boîte';

  @override
  String get appDescription =>
      'Comparez les orientations alignées à 90° pour savoir combien d’articles rectangulaires identiques entrent dans une boîte.';

  @override
  String get languageTooltip => 'Choisir la langue';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get appearanceTooltip => 'Choisir l’apparence';

  @override
  String get appearanceMaterial => 'Matériel';

  @override
  String get appearanceFlat => 'Plat';

  @override
  String get appearanceSoft => 'Doux';

  @override
  String get unitLabel => 'Unité';

  @override
  String get millimetres => 'Millimètres (mm)';

  @override
  String get centimetres => 'Centimètres (cm)';

  @override
  String get inches => 'Pouces (in)';

  @override
  String get unitless => 'Sans unité';

  @override
  String get boxDimensions => 'Dimensions de la boîte';

  @override
  String get itemDimensions => 'Dimensions de l’article';

  @override
  String get boxLength => 'Longueur de la boîte';

  @override
  String get boxWidth => 'Largeur de la boîte';

  @override
  String get boxHeight => 'Hauteur de la boîte';

  @override
  String get itemLength => 'Longueur de l’article';

  @override
  String get itemWidth => 'Largeur de l’article';

  @override
  String get itemHeight => 'Hauteur de l’article';

  @override
  String get calculateFit => 'Calculer la capacité';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get errorRequired => 'Saisissez une valeur';

  @override
  String get errorPositive => 'Saisissez un nombre positif';

  @override
  String get errorNumber => 'Saisissez un nombre valide';

  @override
  String get errorFinite => 'Saisissez un nombre fini';

  @override
  String get errorPrecision => 'Utilisez au maximum 3 décimales';

  @override
  String get errorLimit => 'Saisissez au plus 1 000 000 000';

  @override
  String get resultsTitle => 'Résultats par orientation';

  @override
  String get bestFit => 'Meilleur ajustement';

  @override
  String get orientation => 'Orientation';

  @override
  String acrossLength(int count) {
    return 'Sur la longueur : $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Sur la largeur : $count';
  }

  @override
  String layers(int count) {
    return 'Couches : $count';
  }

  @override
  String totalItems(String count) {
    return 'Total d’articles : $count';
  }

  @override
  String unusedLength(String value) {
    return 'Longueur inutilisée : $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Largeur inutilisée : $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Hauteur inutilisée : $value';
  }

  @override
  String get nothingFits => 'Rien ne tient avec les dimensions saisies';

  @override
  String get assumptionsTitle => 'Avant l’emballage';

  @override
  String get assumptions =>
      'Utilise les dimensions intérieures utiles et des articles rectangulaires rigides identiques disposés sur une grille alignée simple. La rotation oblique, la compression, l’emboîtement, les séparateurs, le rembourrage, l’épaisseur des parois, les limites de charge et les tailles mixtes ne sont pas pris en compte.';

  @override
  String get helpTooltip => 'Aide et guide';

  @override
  String get helpTitle => 'Guide du planificateur de rangement en boîte';

  @override
  String get helpProblemSolvedTitle => 'Problème résolu';

  @override
  String get helpProblemSolvedContent =>
      'Calcule combien d’articles rectangulaires identiques tiennent dans une boîte rectangulaire lorsque tous sont posés dans le même sens selon une grille alignée. L’app teste chaque orientation à 90° de l’article et les classe par total d’articles.';

  @override
  String get helpHowToUseTitle => 'Mode d\'emploi';

  @override
  String get helpHowToUseContent =>
      'Choisissez une unité si besoin, saisissez la longueur, la largeur et la hauteur de la boîte puis de l’article, et touchez Calculer la capacité. Utilisez la même unité pour les six valeurs. Réinitialiser efface les valeurs, les résultats et l’unité.';

  @override
  String get helpReadingResultsTitle => 'Lecture des résultats';

  @override
  String get helpReadingResultsContent =>
      'Résultats par orientation liste chaque orientation distincte de l’article sous la forme longueur × largeur × hauteur, le Meilleur ajustement en premier. Chaque carte indique Sur la longueur, Sur la largeur, Couches, Total d’articles ainsi que la longueur, la largeur et la hauteur inutilisées dans la boîte. Si aucune orientation ne permet de placer un seul article, un avis indique que rien ne tient.';

  @override
  String get helpExampleTitle => 'Exemple';

  @override
  String get helpExampleContent =>
      'Boîte 100 × 60 × 40 cm, article 30 × 20 × 10 cm.\nMeilleur ajustement : 20 × 30 × 10 — Sur la longueur : 5, Sur la largeur : 2, Couches : 4, Total d’articles : 40. Longueur, largeur et hauteur inutilisées : 0 cm. L’orientation 30 × 20 × 10 n’en place que 36.';

  @override
  String get helpLimitsTitle => 'Validations et limites';

  @override
  String get helpLimitsContent =>
      'Les six valeurs sont obligatoires. Chacune doit être un nombre positif d’au plus 1 000 000 000, avec 3 décimales au maximum. Pour les décimales, utilisez la virgule, comme dans 8,5. N’utilisez pas de séparateur de milliers : saisissez 1000, et non 1.000 ou 1 000, et ne combinez pas le point et la virgule. Les articles sont supposés rigides et identiques, tous orientés de la même façon dans une grille droite : pas d’orientations mixtes ou inclinées, de calage, d’épaisseur de paroi, de poids ni de fragilité. L’unité sert uniquement à étiqueter les résultats ; les valeurs ne sont pas converties.';

  @override
  String get helpDataAndPrivacyTitle => 'Données locales et publicités';

  @override
  String get helpDataAndPrivacyContent =>
      'Les calculs sont effectués sur votre appareil et l’app n’envoie rien d’elle-même. Les dimensions et le résultat ne quittent l’appareil que si vous touchez « Copier le résultat » ou « Partager le résultat » et choisissez où les coller ou les envoyer. Les dernières dimensions, l’unité et le résultat sont enregistrés sur cet appareil et restaurés la fois suivante ; Réinitialiser les efface. La langue et l’apparence choisies sont aussi stockées sur l’appareil. Une bannière publicitaire standard s’affiche en bas de l’écran et nécessite une connexion Internet.';

  @override
  String get adPrivacyOptions => 'Confidentialité des publicités';

  @override
  String get adPrivacyError =>
      'Les options de confidentialité sont indisponibles. Réessayez plus tard.';

  @override
  String get copyResultTooltip => 'Copier le résultat';

  @override
  String get shareResultTooltip => 'Partager le résultat';

  @override
  String get resultCopied => 'Résultat copié';

  @override
  String get tryExample => 'Essayer l’exemple';

  @override
  String summaryBox(String value) {
    return 'Dimensions de la boîte : $value';
  }

  @override
  String summaryItem(String value) {
    return 'Dimensions de l’article : $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Meilleur ajustement : $value';
  }
}
