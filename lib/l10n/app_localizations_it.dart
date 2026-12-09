// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Pianificatore scatole';

  @override
  String get appDescription =>
      'Confronta gli orientamenti allineati a 90° per sapere quanti oggetti rettangolari identici entrano in una scatola.';

  @override
  String get languageTooltip => 'Scegli lingua';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get appearanceTooltip => 'Scegli aspetto';

  @override
  String get appearanceMaterial => 'Materiale';

  @override
  String get appearanceFlat => 'Piatto';

  @override
  String get appearanceSoft => 'Morbido';

  @override
  String get unitLabel => 'Unità';

  @override
  String get millimetres => 'Millimetri (mm)';

  @override
  String get centimetres => 'Centimetri (cm)';

  @override
  String get inches => 'Pollici (in)';

  @override
  String get unitless => 'Senza unità';

  @override
  String get boxDimensions => 'Dimensioni scatola';

  @override
  String get itemDimensions => 'Dimensioni oggetto';

  @override
  String get boxLength => 'Lunghezza scatola';

  @override
  String get boxWidth => 'Larghezza scatola';

  @override
  String get boxHeight => 'Altezza scatola';

  @override
  String get itemLength => 'Lunghezza oggetto';

  @override
  String get itemWidth => 'Larghezza oggetto';

  @override
  String get itemHeight => 'Altezza oggetto';

  @override
  String get calculateFit => 'Calcola capienza';

  @override
  String get reset => 'Reimposta';

  @override
  String get errorRequired => 'Inserisci un valore';

  @override
  String get errorPositive => 'Inserisci un numero positivo';

  @override
  String get errorNumber => 'Inserisci un numero valido';

  @override
  String get errorFinite => 'Inserisci un numero finito';

  @override
  String get errorPrecision => 'Usa al massimo 3 decimali';

  @override
  String get errorLimit => 'Inserisci al massimo 1.000.000.000';

  @override
  String get resultsTitle => 'Risultati per orientamento';

  @override
  String get bestFit => 'Migliore disposizione';

  @override
  String get orientation => 'Orientamento';

  @override
  String acrossLength(int count) {
    return 'Lungo la lunghezza: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Lungo la larghezza: $count';
  }

  @override
  String layers(int count) {
    return 'Strati: $count';
  }

  @override
  String totalItems(String count) {
    return 'Oggetti totali: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Lunghezza inutilizzata: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Larghezza inutilizzata: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Altezza inutilizzata: $value';
  }

  @override
  String get nothingFits => 'Nulla entra con le dimensioni inserite';

  @override
  String get assumptionsTitle => 'Prima di imballare';

  @override
  String get assumptions =>
      'Usa le dimensioni interne utili e oggetti rettangolari rigidi identici in una semplice griglia allineata. Non considera rotazioni oblique, compressione, annidamento, divisori, imbottitura, spessore delle pareti, limiti di carico o dimensioni miste.';

  @override
  String get helpTooltip => 'Guida e aiuto';

  @override
  String get helpTitle => 'Guida alla pianificazione imballaggio scatole';

  @override
  String get helpProblemSolvedTitle => 'Problema risolto';

  @override
  String get helpProblemSolvedContent =>
      'Calcola quanti oggetti rettangolari identici entrano in una scatola rettangolare quando sono tutti orientati allo stesso modo in una griglia allineata. Prova ogni orientamento a 90° dell’oggetto e li ordina per numero totale di oggetti.';

  @override
  String get helpHowToUseTitle => 'Come usare';

  @override
  String get helpHowToUseContent =>
      'Se vuoi, scegli un’unità, inserisci lunghezza, larghezza e altezza della scatola e dell’oggetto, poi tocca Calcola capienza. Usa la stessa unità per tutti e sei i valori. Reimposta cancella valori, risultati e unità.';

  @override
  String get helpReadingResultsTitle => 'Lettura dei risultati';

  @override
  String get helpReadingResultsContent =>
      'Risultati per orientamento elenca ogni orientamento distinto dell’oggetto come lunghezza × larghezza × altezza, con la Migliore disposizione per prima. Ogni scheda mostra Lungo la lunghezza, Lungo la larghezza, Strati, Oggetti totali e la lunghezza, la larghezza e l’altezza inutilizzate nella scatola. Se nessun orientamento contiene nemmeno un oggetto, compare un avviso che non entra nulla.';

  @override
  String get helpExampleTitle => 'Esempio';

  @override
  String get helpExampleContent =>
      'Scatola 100 × 60 × 40 cm, oggetto 30 × 20 × 10 cm.\nMigliore disposizione: 20 × 30 × 10 — Lungo la lunghezza: 5, Lungo la larghezza: 2, Strati: 4, Oggetti totali: 40. Lunghezza, larghezza e altezza inutilizzate: 0 cm. L’orientamento 30 × 20 × 10 ne contiene solo 36.';

  @override
  String get helpLimitsTitle => 'Validazione e limitazioni';

  @override
  String get helpLimitsContent =>
      'Tutti e sei i valori sono obbligatori. Ognuno deve essere un numero positivo fino a 1.000.000.000 con al massimo 3 decimali. Per i decimali usa la virgola, come in 8,5. Non usare separatori delle migliaia: scrivi 1000, non 1.000 o 1 000, e non combinare il punto con la virgola. Gli oggetti sono considerati rigidi e identici, tutti con lo stesso orientamento in una griglia dritta: niente orientamenti misti o inclinati, imbottitura, spessore delle pareti, peso o fragilità. L’unità serve solo a etichettare i risultati; i valori non vengono convertiti.';

  @override
  String get helpDataAndPrivacyTitle => 'Dati locali e annunci';

  @override
  String get helpDataAndPrivacyContent =>
      'I calcoli avvengono sul dispositivo e l’app non invia nulla di sua iniziativa. Dimensioni e risultato lasciano il dispositivo solo se tocchi «Copia risultato» o «Condividi risultato» e scegli tu dove incollarli o inviarli. Le ultime dimensioni, l’unità e il risultato vengono salvati su questo dispositivo e ripristinati la volta successiva; Reimposta li cancella. Anche la lingua e l’aspetto scelti vengono salvati sul dispositivo. In fondo allo schermo compare un banner pubblicitario standard che richiede una connessione a Internet.';

  @override
  String get adPrivacyOptions => 'Privacy degli annunci';

  @override
  String get adPrivacyError =>
      'Le opzioni sulla privacy non sono disponibili. Riprova più tardi.';

  @override
  String get copyResultTooltip => 'Copia risultato';

  @override
  String get shareResultTooltip => 'Condividi risultato';

  @override
  String get resultCopied => 'Risultato copiato';

  @override
  String get tryExample => 'Prova esempio';

  @override
  String summaryBox(String value) {
    return 'Dimensioni scatola: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Dimensioni oggetto: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Migliore disposizione: $value';
  }
}
