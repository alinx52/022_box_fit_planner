// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Planejador de caixas';

  @override
  String get appDescription =>
      'Compare orientações alinhadas a 90° para saber quantos itens retangulares idênticos cabem em uma caixa.';

  @override
  String get languageTooltip => 'Escolher idioma';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appearanceTooltip => 'Escolher aparência';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plano';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get unitLabel => 'Unidade';

  @override
  String get millimetres => 'Milímetros (mm)';

  @override
  String get centimetres => 'Centímetros (cm)';

  @override
  String get inches => 'Polegadas (in)';

  @override
  String get unitless => 'Sem unidade';

  @override
  String get boxDimensions => 'Dimensões da caixa';

  @override
  String get itemDimensions => 'Dimensões do item';

  @override
  String get boxLength => 'Comprimento da caixa';

  @override
  String get boxWidth => 'Largura da caixa';

  @override
  String get boxHeight => 'Altura da caixa';

  @override
  String get itemLength => 'Comprimento do item';

  @override
  String get itemWidth => 'Largura do item';

  @override
  String get itemHeight => 'Altura do item';

  @override
  String get calculateFit => 'Calcular capacidade';

  @override
  String get reset => 'Redefinir';

  @override
  String get errorRequired => 'Digite um valor';

  @override
  String get errorPositive => 'Digite um número positivo';

  @override
  String get errorNumber => 'Digite um número válido';

  @override
  String get errorFinite => 'Digite um número finito';

  @override
  String get errorPrecision => 'Use no máximo 3 casas decimais';

  @override
  String get errorLimit => 'Digite até 1.000.000.000';

  @override
  String get resultsTitle => 'Resultados por orientação';

  @override
  String get bestFit => 'Melhor encaixe';

  @override
  String get orientation => 'Orientação';

  @override
  String acrossLength(int count) {
    return 'No comprimento: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Na largura: $count';
  }

  @override
  String layers(int count) {
    return 'Camadas: $count';
  }

  @override
  String totalItems(String count) {
    return 'Total de itens: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Comprimento não usado: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Largura não usada: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Altura não usada: $value';
  }

  @override
  String get nothingFits => 'Nada cabe com as dimensões informadas';

  @override
  String get assumptionsTitle => 'Antes de embalar';

  @override
  String get assumptions =>
      'Usa as dimensões internas úteis da caixa e itens retangulares rígidos e idênticos em uma grade alinhada simples. Não considera rotação inclinada, compressão, encaixe interno, divisórias, acolchoamento, espessura da parede, limites de carga nem tamanhos variados.';

  @override
  String get helpTooltip => 'Ajuda e guia';

  @override
  String get helpTitle => 'Guia do Planejador de Encaixe em Caixas';

  @override
  String get helpProblemSolvedTitle => 'Problema resolvido';

  @override
  String get helpProblemSolvedContent =>
      'Calcula quantos itens retangulares idênticos cabem em uma caixa retangular quando todos ficam na mesma direção em uma grade alinhada. Testa cada orientação de 90° do item e as ordena pelo total de itens.';

  @override
  String get helpHowToUseTitle => 'Como usar';

  @override
  String get helpHowToUseContent =>
      'Se quiser, escolha uma unidade, informe o comprimento, a largura e a altura da caixa e do item e toque em Calcular capacidade. Use a mesma unidade nos seis valores. Redefinir limpa os valores, os resultados e a unidade.';

  @override
  String get helpReadingResultsTitle => 'Leitura dos resultados';

  @override
  String get helpReadingResultsContent =>
      'Resultados por orientação lista cada orientação diferente do item como comprimento × largura × altura, com o Melhor encaixe primeiro. Cada cartão mostra No comprimento, Na largura, Camadas, Total de itens e o comprimento, a largura e a altura não usados na caixa. Se nenhuma orientação comportar nem um item, aparece um aviso de que nada cabe.';

  @override
  String get helpExampleTitle => 'Exemplo';

  @override
  String get helpExampleContent =>
      'Caixa 100 × 60 × 40 cm, item 30 × 20 × 10 cm.\nMelhor encaixe: 20 × 30 × 10 — No comprimento: 5, Na largura: 2, Camadas: 4, Total de itens: 40. Comprimento, largura e altura não usados: 0 cm. A orientação 30 × 20 × 10 comporta só 36.';

  @override
  String get helpLimitsTitle => 'Validação e limites';

  @override
  String get helpLimitsContent =>
      'Os seis valores são obrigatórios. Cada um deve ser um número positivo de até 1.000.000.000 com no máximo 3 casas decimais. Use vírgula nas casas decimais, como em 8,5. Não use separador de milhares: escreva 1000, e não 1.000 ou 1 000, e não combine o ponto com a vírgula. Os itens são considerados rígidos e idênticos, todos na mesma orientação em uma grade reta: sem orientações mistas ou inclinadas, enchimento, espessura das paredes, peso ou fragilidade. A unidade só rotula os resultados; os valores não são convertidos.';

  @override
  String get helpDataAndPrivacyTitle => 'Dados locais e anúncios';

  @override
  String get helpDataAndPrivacyContent =>
      'Os cálculos são feitos no seu dispositivo e o app não envia nada por conta própria. As dimensões e o resultado só saem do dispositivo se você tocar em “Copiar resultado” ou “Compartilhar resultado” e escolher onde colar ou enviar. As últimas dimensões, a unidade e o resultado ficam salvos neste dispositivo e são restaurados na próxima vez; Redefinir apaga esses dados. O idioma e a aparência escolhidos também ficam salvos no dispositivo. Um banner de anúncio padrão aparece na parte inferior da tela e precisa de conexão com a internet.';

  @override
  String get adPrivacyOptions => 'Privacidade dos anúncios';

  @override
  String get adPrivacyError =>
      'As opções de privacidade estão indisponíveis. Tente novamente mais tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartilhar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Testar exemplo';

  @override
  String summaryBox(String value) {
    return 'Dimensões da caixa: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Dimensões do item: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Melhor encaixe: $value';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Planejador de caixas';

  @override
  String get appDescription =>
      'Compare orientações alinhadas a 90° para saber quantos itens retangulares idênticos cabem em uma caixa.';

  @override
  String get languageTooltip => 'Escolher idioma';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appearanceTooltip => 'Escolher aparência';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plano';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get unitLabel => 'Unidade';

  @override
  String get millimetres => 'Milímetros (mm)';

  @override
  String get centimetres => 'Centímetros (cm)';

  @override
  String get inches => 'Polegadas (in)';

  @override
  String get unitless => 'Sem unidade';

  @override
  String get boxDimensions => 'Dimensões da caixa';

  @override
  String get itemDimensions => 'Dimensões do item';

  @override
  String get boxLength => 'Comprimento da caixa';

  @override
  String get boxWidth => 'Largura da caixa';

  @override
  String get boxHeight => 'Altura da caixa';

  @override
  String get itemLength => 'Comprimento do item';

  @override
  String get itemWidth => 'Largura do item';

  @override
  String get itemHeight => 'Altura do item';

  @override
  String get calculateFit => 'Calcular capacidade';

  @override
  String get reset => 'Redefinir';

  @override
  String get errorRequired => 'Digite um valor';

  @override
  String get errorPositive => 'Digite um número positivo';

  @override
  String get errorNumber => 'Digite um número válido';

  @override
  String get errorFinite => 'Digite um número finito';

  @override
  String get errorPrecision => 'Use no máximo 3 casas decimais';

  @override
  String get errorLimit => 'Digite até 1.000.000.000';

  @override
  String get resultsTitle => 'Resultados por orientação';

  @override
  String get bestFit => 'Melhor encaixe';

  @override
  String get orientation => 'Orientação';

  @override
  String acrossLength(int count) {
    return 'No comprimento: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Na largura: $count';
  }

  @override
  String layers(int count) {
    return 'Camadas: $count';
  }

  @override
  String totalItems(String count) {
    return 'Total de itens: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Comprimento não usado: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Largura não usada: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Altura não usada: $value';
  }

  @override
  String get nothingFits => 'Nada cabe com as dimensões informadas';

  @override
  String get assumptionsTitle => 'Antes de embalar';

  @override
  String get assumptions =>
      'Usa as dimensões internas úteis da caixa e itens retangulares rígidos e idênticos em uma grade alinhada simples. Não considera rotação inclinada, compressão, encaixe interno, divisórias, acolchoamento, espessura da parede, limites de carga nem tamanhos variados.';

  @override
  String get helpTooltip => 'Ajuda e guia';

  @override
  String get helpTitle => 'Guia do Planejador de Encaixe em Caixas';

  @override
  String get helpProblemSolvedTitle => 'Problema resolvido';

  @override
  String get helpProblemSolvedContent =>
      'Calcula quantos itens retangulares idênticos cabem em uma caixa retangular quando todos ficam na mesma direção em uma grade alinhada. Testa cada orientação de 90° do item e as ordena pelo total de itens.';

  @override
  String get helpHowToUseTitle => 'Como usar';

  @override
  String get helpHowToUseContent =>
      'Se quiser, escolha uma unidade, informe o comprimento, a largura e a altura da caixa e do item e toque em Calcular capacidade. Use a mesma unidade nos seis valores. Redefinir limpa os valores, os resultados e a unidade.';

  @override
  String get helpReadingResultsTitle => 'Leitura dos resultados';

  @override
  String get helpReadingResultsContent =>
      'Resultados por orientação lista cada orientação diferente do item como comprimento × largura × altura, com o Melhor encaixe primeiro. Cada cartão mostra No comprimento, Na largura, Camadas, Total de itens e o comprimento, a largura e a altura não usados na caixa. Se nenhuma orientação comportar nem um item, aparece um aviso de que nada cabe.';

  @override
  String get helpExampleTitle => 'Exemplo';

  @override
  String get helpExampleContent =>
      'Caixa 100 × 60 × 40 cm, item 30 × 20 × 10 cm.\nMelhor encaixe: 20 × 30 × 10 — No comprimento: 5, Na largura: 2, Camadas: 4, Total de itens: 40. Comprimento, largura e altura não usados: 0 cm. A orientação 30 × 20 × 10 comporta só 36.';

  @override
  String get helpLimitsTitle => 'Validação e limites';

  @override
  String get helpLimitsContent =>
      'Os seis valores são obrigatórios. Cada um deve ser um número positivo de até 1.000.000.000 com no máximo 3 casas decimais. Use vírgula nas casas decimais, como em 8,5. Não use separador de milhar: digite 1000, e não 1.000 ou 1 000, e não combine o ponto com a vírgula. Os itens são considerados rígidos e idênticos, todos na mesma orientação em uma grade reta: sem orientações mistas ou inclinadas, enchimento, espessura das paredes, peso ou fragilidade. A unidade só rotula os resultados; os valores não são convertidos.';

  @override
  String get helpDataAndPrivacyTitle => 'Dados locais e anúncios';

  @override
  String get helpDataAndPrivacyContent =>
      'Os cálculos são feitos no seu dispositivo e o app não envia nada por conta própria. As dimensões e o resultado só saem do dispositivo se você tocar em “Copiar resultado” ou “Compartilhar resultado” e escolher onde colar ou enviar. As últimas dimensões, a unidade e o resultado ficam salvos neste dispositivo e são restaurados na próxima vez; Redefinir apaga esses dados. O idioma e a aparência escolhidos também ficam salvos no dispositivo. Um banner de anúncio padrão aparece na parte inferior da tela e precisa de conexão com a internet.';

  @override
  String get adPrivacyOptions => 'Privacidade dos anúncios';

  @override
  String get adPrivacyError =>
      'As opções de privacidade estão indisponíveis. Tente novamente mais tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartilhar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Testar exemplo';

  @override
  String summaryBox(String value) {
    return 'Dimensões da caixa: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Dimensões do item: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Melhor encaixe: $value';
  }
}
