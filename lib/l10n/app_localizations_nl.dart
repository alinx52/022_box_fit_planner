// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Doospasplanner';

  @override
  String get appDescription =>
      'Vergelijk haaks uitgelijnde standen om te zien hoeveel identieke rechthoekige voorwerpen in een doos passen.';

  @override
  String get languageTooltip => 'Taal kiezen';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get appearanceTooltip => 'Weergave kiezen';

  @override
  String get appearanceMaterial => 'Materiaal';

  @override
  String get appearanceFlat => 'Vlak';

  @override
  String get appearanceSoft => 'Zacht';

  @override
  String get unitLabel => 'Eenheid';

  @override
  String get millimetres => 'Millimeter (mm)';

  @override
  String get centimetres => 'Centimeter (cm)';

  @override
  String get inches => 'Inch (in)';

  @override
  String get unitless => 'Geen eenheid';

  @override
  String get boxDimensions => 'Afmetingen doos';

  @override
  String get itemDimensions => 'Afmetingen voorwerp';

  @override
  String get boxLength => 'Lengte doos';

  @override
  String get boxWidth => 'Breedte doos';

  @override
  String get boxHeight => 'Hoogte doos';

  @override
  String get itemLength => 'Lengte voorwerp';

  @override
  String get itemWidth => 'Breedte voorwerp';

  @override
  String get itemHeight => 'Hoogte voorwerp';

  @override
  String get calculateFit => 'Pasvorm berekenen';

  @override
  String get reset => 'Opnieuw instellen';

  @override
  String get errorRequired => 'Voer een waarde in';

  @override
  String get errorPositive => 'Voer een positief getal in';

  @override
  String get errorNumber => 'Voer een geldig getal in';

  @override
  String get errorFinite => 'Voer een eindig getal in';

  @override
  String get errorPrecision => 'Gebruik maximaal 3 decimalen';

  @override
  String get errorLimit => 'Voer maximaal 1.000.000.000 in';

  @override
  String get resultsTitle => 'Resultaten per stand';

  @override
  String get bestFit => 'Beste pasvorm';

  @override
  String get orientation => 'Stand';

  @override
  String acrossLength(int count) {
    return 'Over de lengte: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Over de breedte: $count';
  }

  @override
  String layers(int count) {
    return 'Lagen: $count';
  }

  @override
  String totalItems(String count) {
    return 'Totaal voorwerpen: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Ongebruikte lengte: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Ongebruikte breedte: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Ongebruikte hoogte: $value';
  }

  @override
  String get nothingFits => 'Er past niets met de ingevoerde afmetingen';

  @override
  String get assumptionsTitle => 'Voor het inpakken';

  @override
  String get assumptions =>
      'Gebruikt bruikbare binnenmaten en stijve, identieke rechthoekige voorwerpen in een eenvoudig uitgelijnd raster. Schuin draaien, samendrukken, nesten, tussenschotten, opvulling, wanddikte, belastingslimieten en gemengde maten worden niet meegenomen.';

  @override
  String get helpTooltip => 'Hulp en gids';

  @override
  String get helpTitle => 'Gids voor doospakking';

  @override
  String get helpProblemSolvedTitle => 'Opgelost probleem';

  @override
  String get helpProblemSolvedContent =>
      'Berekent hoeveel identieke rechthoekige voorwerpen in een rechthoekige doos passen als ze allemaal in dezelfde stand in een recht raster liggen. Elke stand van het voorwerp onder 90° wordt geprobeerd en gerangschikt op totaal aantal voorwerpen.';

  @override
  String get helpHowToUseTitle => 'Gebruiksaanwijzing';

  @override
  String get helpHowToUseContent =>
      'Kies eventueel een eenheid, vul lengte, breedte en hoogte van de doos en van het voorwerp in en tik op Pasvorm berekenen. Gebruik voor alle zes waarden dezelfde eenheid. Opnieuw instellen wist waarden, resultaten en eenheid.';

  @override
  String get helpReadingResultsTitle => 'Resultaten aflezen';

  @override
  String get helpReadingResultsContent =>
      'Resultaten per stand toont elke afzonderlijke stand van het voorwerp als lengte × breedte × hoogte, met de Beste pasvorm bovenaan. Elke kaart toont Over de lengte, Over de breedte, Lagen, Totaal voorwerpen en de ongebruikte lengte, breedte en hoogte in de doos. Past in geen enkele stand ook maar één voorwerp, dan verschijnt een melding dat er niets past.';

  @override
  String get helpExampleTitle => 'Voorbeeld';

  @override
  String get helpExampleContent =>
      'Doos 100 × 60 × 40 cm, voorwerp 30 × 20 × 10 cm.\nBeste pasvorm: 20 × 30 × 10 — Over de lengte: 5, Over de breedte: 2, Lagen: 4, Totaal voorwerpen: 40. Ongebruikte lengte, breedte en hoogte zijn allemaal 0 cm. In de stand 30 × 20 × 10 passen er maar 36.';

  @override
  String get helpLimitsTitle => 'Validatie & Beperkingen';

  @override
  String get helpLimitsContent =>
      'Alle zes waarden zijn verplicht. Elke waarde moet een positief getal tot 1.000.000.000 zijn met maximaal 3 decimalen. Gebruik voor decimalen een komma, zoals in 8,5. Gebruik geen scheidingsteken voor duizendtallen: typ 1000, niet 1.000 of 1 000, en combineer punt en komma niet. Voorwerpen gelden als stijf en identiek, allemaal in dezelfde stand in een recht raster: geen gemengde of schuine standen, opvulling, wanddikte, gewicht of breekbaarheid. De eenheid labelt alleen de resultaten; waarden worden niet omgerekend.';

  @override
  String get helpDataAndPrivacyTitle => 'Lokale gegevens & Advertenties';

  @override
  String get helpDataAndPrivacyContent =>
      'Berekeningen gebeuren op je apparaat en de app verzendt uit zichzelf niets. Je afmetingen en resultaat verlaten het apparaat alleen als je op ‘Resultaat kopiëren’ of ‘Resultaat delen’ tikt en zelf kiest waar je ze plakt of naartoe stuurt. Je laatste afmetingen, eenheid en resultaat worden op dit apparaat opgeslagen en de volgende keer hersteld; Opnieuw instellen wist ze. Ook je gekozen taal en weergave worden op het apparaat bewaard. Onderaan het scherm staat een standaard banneradvertentie die een internetverbinding nodig heeft.';

  @override
  String get adPrivacyOptions => 'Privacyopties voor advertenties';

  @override
  String get adPrivacyError =>
      'De privacyopties zijn niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get copyResultTooltip => 'Resultaat kopiëren';

  @override
  String get shareResultTooltip => 'Resultaat delen';

  @override
  String get resultCopied => 'Resultaat gekopieerd';

  @override
  String get tryExample => 'Voorbeeld proberen';

  @override
  String summaryBox(String value) {
    return 'Afmetingen doos: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Afmetingen voorwerp: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Beste pasvorm: $value';
  }
}
