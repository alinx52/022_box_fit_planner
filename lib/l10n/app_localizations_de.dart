// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Kartongrößen-Planer';

  @override
  String get appDescription =>
      'Vergleicht alle rechtwinklig ausgerichteten Lagen und zeigt, wie viele gleiche quaderförmige Gegenstände in einen Karton passen.';

  @override
  String get languageTooltip => 'Sprache wählen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get appearanceTooltip => 'Darstellung wählen';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Flach';

  @override
  String get appearanceSoft => 'Weich';

  @override
  String get unitLabel => 'Einheit';

  @override
  String get millimetres => 'Millimeter (mm)';

  @override
  String get centimetres => 'Zentimeter (cm)';

  @override
  String get inches => 'Zoll (in)';

  @override
  String get unitless => 'Ohne Einheit';

  @override
  String get boxDimensions => 'Kartonmaße';

  @override
  String get itemDimensions => 'Gegenstandsmaße';

  @override
  String get boxLength => 'Kartonlänge';

  @override
  String get boxWidth => 'Kartonbreite';

  @override
  String get boxHeight => 'Kartonhöhe';

  @override
  String get itemLength => 'Gegenstandslänge';

  @override
  String get itemWidth => 'Gegenstandsbreite';

  @override
  String get itemHeight => 'Gegenstandshöhe';

  @override
  String get calculateFit => 'Passform berechnen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get errorRequired => 'Wert eingeben';

  @override
  String get errorPositive => 'Positive Zahl eingeben';

  @override
  String get errorNumber => 'Gültige Zahl eingeben';

  @override
  String get errorFinite => 'Endliche Zahl eingeben';

  @override
  String get errorPrecision => 'Höchstens 3 Dezimalstellen verwenden';

  @override
  String get errorLimit => 'Höchstens 1.000.000.000 eingeben';

  @override
  String get resultsTitle => 'Ergebnisse nach Ausrichtung';

  @override
  String get bestFit => 'Beste Passform';

  @override
  String get orientation => 'Ausrichtung';

  @override
  String acrossLength(int count) {
    return 'Entlang der Länge: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Entlang der Breite: $count';
  }

  @override
  String layers(int count) {
    return 'Lagen: $count';
  }

  @override
  String totalItems(String count) {
    return 'Gegenstände gesamt: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Ungenutzte Länge: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Ungenutzte Breite: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Ungenutzte Höhe: $value';
  }

  @override
  String get nothingFits => 'Mit den eingegebenen Maßen passt nichts hinein';

  @override
  String get assumptionsTitle => 'Vor dem Packen';

  @override
  String get assumptions =>
      'Verwendet nutzbare Innenmaße und starre, gleiche quaderförmige Gegenstände in einem einfachen ausgerichteten Raster. Schräge Drehung, Kompression, Verschachtelung, Trennwände, Polsterung, Wandstärke, Belastungsgrenzen und gemischte Größen werden nicht berücksichtigt.';

  @override
  String get helpTooltip => 'Hilfe & Anleitung';

  @override
  String get helpTitle => 'Karton-Packplaner-Leitfaden';

  @override
  String get helpProblemSolvedTitle => 'Gelöstes Problem';

  @override
  String get helpProblemSolvedContent =>
      'Berechnet, wie viele gleiche quaderförmige Gegenstände in einen quaderförmigen Karton passen, wenn alle gleich ausgerichtet in einem geraden Raster liegen. Jede 90°-Ausrichtung des Gegenstands wird geprüft und nach der Gesamtzahl sortiert.';

  @override
  String get helpHowToUseTitle => 'Bedienung';

  @override
  String get helpHowToUseContent =>
      'Wählen Sie bei Bedarf eine Einheit, geben Sie Länge, Breite und Höhe des Kartons und des Gegenstands ein und tippen Sie auf Passform berechnen. Verwenden Sie für alle sechs Werte dieselbe Einheit. Zurücksetzen löscht Werte, Ergebnisse und Einheit.';

  @override
  String get helpReadingResultsTitle => 'Ergebnisse verstehen';

  @override
  String get helpReadingResultsContent =>
      'Ergebnisse nach Ausrichtung zeigt jede unterschiedliche Ausrichtung als Länge × Breite × Höhe, die Beste Passform zuerst. Jede Karte nennt Entlang der Länge, Entlang der Breite, Lagen, Gegenstände gesamt sowie die ungenutzte Länge, Breite und Höhe im Karton. Passt in keiner Ausrichtung auch nur ein Gegenstand, erscheint ein entsprechender Hinweis.';

  @override
  String get helpExampleTitle => 'Beispiel';

  @override
  String get helpExampleContent =>
      'Karton 100 × 60 × 40 cm, Gegenstand 30 × 20 × 10 cm.\nBeste Passform: 20 × 30 × 10 — Entlang der Länge: 5, Entlang der Breite: 2, Lagen: 4, Gegenstände gesamt: 40. Ungenutzte Länge, Breite und Höhe betragen jeweils 0 cm. Die Ausrichtung 30 × 20 × 10 fasst nur 36.';

  @override
  String get helpLimitsTitle => 'Validierung & Grenzen';

  @override
  String get helpLimitsContent =>
      'Alle sechs Werte sind Pflichtfelder. Jeder muss eine positive Zahl bis 1.000.000.000 mit höchstens 3 Nachkommastellen sein. Dezimalstellen werden mit Komma geschrieben, z. B. 8,5. Tausendertrennzeichen sind nicht erlaubt: Geben Sie 1000 ein, nicht 1.000 oder 1 000, und mischen Sie Punkt und Komma nicht. Gegenstände gelten als starr und gleich groß und liegen alle gleich ausgerichtet in einem geraden Raster: keine gemischten oder schrägen Ausrichtungen, kein Polster, keine Wandstärke, kein Gewicht und keine Zerbrechlichkeit. Die Einheit beschriftet nur die Ergebnisse; Werte werden nicht umgerechnet.';

  @override
  String get helpDataAndPrivacyTitle => 'Lokale Daten & Werbung';

  @override
  String get helpDataAndPrivacyContent =>
      'Die Berechnung erfolgt auf Ihrem Gerät, und die App sendet von sich aus nichts. Maße und Ergebnis verlassen das Gerät nur, wenn Sie auf „Ergebnis kopieren“ oder „Ergebnis teilen“ tippen und selbst wählen, wo Sie sie einfügen oder wohin Sie sie senden. Die zuletzt eingegebenen Maße, die Einheit und das Ergebnis werden auf diesem Gerät gespeichert und beim nächsten Start wiederhergestellt; Zurücksetzen löscht sie. Auch die gewählte Sprache und Darstellung werden auf dem Gerät gespeichert. Unten auf dem Bildschirm erscheint ein Standard-Werbebanner, das eine Internetverbindung benötigt.';

  @override
  String get adPrivacyOptions => 'Datenschutz für Werbung';

  @override
  String get adPrivacyError =>
      'Datenschutzoptionen sind nicht verfügbar. Bitte später erneut versuchen.';

  @override
  String get copyResultTooltip => 'Ergebnis kopieren';

  @override
  String get shareResultTooltip => 'Ergebnis teilen';

  @override
  String get resultCopied => 'Ergebnis kopiert';

  @override
  String get tryExample => 'Beispiel testen';

  @override
  String summaryBox(String value) {
    return 'Kartonmaße: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Gegenstandsmaße: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Beste Passform: $value';
  }
}
