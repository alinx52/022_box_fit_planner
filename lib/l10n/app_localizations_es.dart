// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Planificador de cajas';

  @override
  String get appDescription =>
      'Compara orientaciones alineadas a 90° para saber cuántos artículos rectangulares idénticos caben en una caja.';

  @override
  String get languageTooltip => 'Elegir idioma';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get appearanceTooltip => 'Elegir apariencia';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plano';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get unitLabel => 'Unidad';

  @override
  String get millimetres => 'Milímetros (mm)';

  @override
  String get centimetres => 'Centímetros (cm)';

  @override
  String get inches => 'Pulgadas (in)';

  @override
  String get unitless => 'Sin unidad';

  @override
  String get boxDimensions => 'Dimensiones de la caja';

  @override
  String get itemDimensions => 'Dimensiones del artículo';

  @override
  String get boxLength => 'Largo de la caja';

  @override
  String get boxWidth => 'Ancho de la caja';

  @override
  String get boxHeight => 'Alto de la caja';

  @override
  String get itemLength => 'Largo del artículo';

  @override
  String get itemWidth => 'Ancho del artículo';

  @override
  String get itemHeight => 'Alto del artículo';

  @override
  String get calculateFit => 'Calcular capacidad';

  @override
  String get reset => 'Restablecer';

  @override
  String get errorRequired => 'Introduce un valor';

  @override
  String get errorPositive => 'Introduce un número positivo';

  @override
  String get errorNumber => 'Introduce un número válido';

  @override
  String get errorFinite => 'Introduce un número finito';

  @override
  String get errorPrecision => 'Usa como máximo 3 decimales';

  @override
  String get errorLimit => 'Introduce 1.000.000.000 o menos';

  @override
  String get resultsTitle => 'Resultados por orientación';

  @override
  String get bestFit => 'Mejor ajuste';

  @override
  String get orientation => 'Orientación';

  @override
  String acrossLength(int count) {
    return 'A lo largo: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'A lo ancho: $count';
  }

  @override
  String layers(int count) {
    return 'Capas: $count';
  }

  @override
  String totalItems(String count) {
    return 'Total de artículos: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Largo sin usar: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Ancho sin usar: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Alto sin usar: $value';
  }

  @override
  String get nothingFits => 'Nada cabe con las dimensiones introducidas';

  @override
  String get assumptionsTitle => 'Antes de embalar';

  @override
  String get assumptions =>
      'Usa las dimensiones interiores útiles de la caja y artículos rectangulares rígidos e idénticos en una cuadrícula alineada simple. No admite giro diagonal, compresión, encaje, separadores, relleno, grosor de pared, límites de carga ni tamaños mezclados.';

  @override
  String get helpTooltip => 'Ayuda y guía';

  @override
  String get helpTitle => 'Guía del planificador de encaje en cajas';

  @override
  String get helpProblemSolvedTitle => 'Problema que resuelve';

  @override
  String get helpProblemSolvedContent =>
      'Calcula cuántos artículos rectangulares idénticos caben en una caja rectangular cuando todos se colocan en la misma dirección en una cuadrícula alineada. Prueba cada orientación de 90° del artículo y las ordena por total de artículos.';

  @override
  String get helpHowToUseTitle => 'Cómo usar';

  @override
  String get helpHowToUseContent =>
      'Si quieres, elige una unidad; luego introduce el largo, el ancho y el alto de la caja y del artículo, y toca Calcular capacidad. Usa la misma unidad para los seis valores. Restablecer borra los valores, los resultados y la unidad.';

  @override
  String get helpReadingResultsTitle => 'Interpretación de resultados';

  @override
  String get helpReadingResultsContent =>
      'Resultados por orientación muestra cada orientación distinta del artículo como largo × ancho × alto, con el Mejor ajuste primero. Cada tarjeta indica A lo largo, A lo ancho, Capas, Total de artículos y el largo, el ancho y el alto sin usar en la caja. Si ninguna orientación admite ni un artículo, aparece un aviso de que nada cabe.';

  @override
  String get helpExampleTitle => 'Ejemplo';

  @override
  String get helpExampleContent =>
      'Caja 100 × 60 × 40 cm, artículo 30 × 20 × 10 cm.\nMejor ajuste: 20 × 30 × 10 — A lo largo: 5, A lo ancho: 2, Capas: 4, Total de artículos: 40. El largo, el ancho y el alto sin usar son 0 cm. La orientación 30 × 20 × 10 solo admite 36.';

  @override
  String get helpLimitsTitle => 'Validaciones y límites';

  @override
  String get helpLimitsContent =>
      'Los seis valores son obligatorios. Cada uno debe ser un número positivo de hasta 1.000.000.000 con un máximo de 3 decimales. Para los decimales, usa la coma, como en 8,5. No uses separadores de miles: escribe 1000, no 1.000 ni 1 000, y no combines el punto con la coma. Se suponen artículos rígidos e idénticos, todos en la misma orientación en una cuadrícula recta: no se consideran orientaciones mixtas ni inclinadas, relleno, grosor de las paredes, peso ni fragilidad. La unidad solo etiqueta los resultados; los valores no se convierten.';

  @override
  String get helpDataAndPrivacyTitle => 'Datos locales y anuncios';

  @override
  String get helpDataAndPrivacyContent =>
      'Los cálculos se hacen en tu dispositivo y la app no envía nada por sí sola. Las dimensiones y el resultado solo salen del dispositivo si tocas «Copiar resultado» o «Compartir resultado» y eliges dónde pegarlos o enviarlos. Las últimas dimensiones, la unidad y el resultado se guardan en este dispositivo y se restauran la próxima vez; Restablecer los borra. El idioma y la apariencia elegidos también se guardan en el dispositivo. En la parte inferior de la pantalla aparece un banner publicitario estándar que necesita conexión a internet.';

  @override
  String get adPrivacyOptions => 'Opciones de privacidad publicitaria';

  @override
  String get adPrivacyError =>
      'Las opciones de privacidad no están disponibles. Inténtalo más tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartir resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Probar ejemplo';

  @override
  String summaryBox(String value) {
    return 'Dimensiones de la caja: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Dimensiones del artículo: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Mejor ajuste: $value';
  }
}
