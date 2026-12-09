import 'dart:async';

import 'help_page.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ad_banner.dart';
import 'app_config.dart';
import 'app_haptics.dart';
import 'app_language_menu.dart';
import 'design_system.dart';
import 'fit_calculator.dart';
import 'l10n/app_localizations.dart';
import 'locale_decimal.dart';
import 'session_store.dart';
import 'task_actions.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.locale,
    required this.onLocaleChanged,
    required this.designStyle,
    required this.onDesignStyleChanged,
  });

  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;
  final String designStyle;
  final ValueChanged<String> onDesignStyleChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

enum _DimensionField {
  boxLength,
  boxWidth,
  boxHeight,
  itemLength,
  itemWidth,
  itemHeight,
}

enum _InputError { required, positive, number, finite, precision, limit }

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final _controllers = <_DimensionField, TextEditingController>{
    for (final field in _DimensionField.values) field: TextEditingController(),
  };
  final _errors = <_DimensionField, _InputError>{};
  List<FitResult>? _results;
  Dimensions? _resultBox;
  Dimensions? _resultItem;
  String _unit = 'cm';
  bool _sessionLoaded = false;
  bool _hasInput = false;
  Timer? _saveTimer;

  /// The HelpPage example: box 100 x 60 x 40 cm, item 30 x 20 x 10 cm.
  static const _example = <_DimensionField, String>{
    _DimensionField.boxLength: '100',
    _DimensionField.boxWidth: '60',
    _DimensionField.boxHeight: '40',
    _DimensionField.itemLength: '30',
    _DimensionField.itemWidth: '20',
    _DimensionField.itemHeight: '10',
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    for (final controller in _controllers.values) {
      controller.addListener(_onTextChanged);
    }
    unawaited(_restoreSession());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _flushPendingSave();
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _flushPendingSave();
  }

  /// Writes a debounced edit immediately instead of dropping it when the app
  /// is backgrounded or the page goes away.
  void _flushPendingSave() {
    if (_saveTimer?.isActive ?? false) _saveSession();
  }

  void _onTextChanged() {
    final hasInput = _controllers.values.any(
      (controller) => controller.text.isNotEmpty,
    );
    if (hasInput != _hasInput) {
      setState(() => _hasInput = hasInput);
    }
    if (!_sessionLoaded) return;
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 400), _saveSession);
  }

  Future<void> _restoreSession() async {
    final saved = await AppSessionStore.load();
    if (!mounted) return;
    // Never overwrite anything the user started typing while loading.
    if (saved == null || _hasInput || _results != null) {
      setState(() => _sessionLoaded = true);
      return;
    }
    final fields = saved['fields'];
    final unit = saved['unit'];
    final result = saved['result'];
    if (fields is Map) {
      for (final field in _DimensionField.values) {
        final text = fields[field.name];
        if (text is String) _controllers[field]!.text = text;
      }
    }
    setState(() {
      if (unit is String && _units.contains(unit)) _unit = unit;
      if (result is List &&
          result.length == 6 &&
          result.every((value) => value is num && value > 0)) {
        final values = [for (final value in result) (value as num).toDouble()];
        _setResult(
          Dimensions(values[0], values[1], values[2]),
          Dimensions(values[3], values[4], values[5]),
        );
      }
      _sessionLoaded = true;
    });
  }

  void _saveSession() {
    _saveTimer?.cancel();
    final box = _resultBox;
    final item = _resultItem;
    unawaited(
      AppSessionStore.save({
        'unit': _unit,
        'fields': {
          for (final entry in _controllers.entries)
            entry.key.name: entry.value.text,
        },
        'result': box == null || item == null || _results == null
            ? null
            : [
                box.length,
                box.width,
                box.height,
                item.length,
                item.width,
                item.height,
              ],
      }),
    );
  }

  void _setResult(Dimensions box, Dimensions item) {
    _resultBox = box;
    _resultItem = item;
    _results = calculateFits(box, item);
  }

  void _tryExample() {
    for (final entry in _example.entries) {
      _controllers[entry.key]!.text = entry.value;
    }
    setState(() => _unit = 'cm');
    _calculate();
  }

  void _selectUnit(String unit) {
    if (unit == _unit) return;
    AppHaptics.selection();
    setState(() => _unit = unit);
    _saveSession();
  }

  String get _decimalSeparator =>
      decimalSeparatorFor(Localizations.localeOf(context).toString());

  _InputError? _validate(String raw, String decimalSeparator) {
    if (raw.trim().isEmpty) return _InputError.required;
    // Locale digits become ASCII and the locale's decimal separator becomes
    // '.'. Mixed separators, spaces and thousands groups such as "1,000" in
    // English or "1.000" in German are rejected, never silently stripped.
    final valueText = normalizeDecimalInput(
      raw,
      decimalSeparator: decimalSeparator,
    );
    if (valueText == null) return _InputError.number;
    final value = double.tryParse(valueText);
    if (value == null) return _InputError.number;
    if (!value.isFinite) return _InputError.finite;
    if (value <= 0) return _InputError.positive;
    if (value > 1000000000) return _InputError.limit;
    if (!RegExp(r'^\+?(?:\d+(?:\.\d*)?|\.\d+)$').hasMatch(valueText)) {
      return _InputError.number;
    }
    final decimalAt = valueText.indexOf('.');
    if (decimalAt >= 0 && valueText.length - decimalAt - 1 > 3) {
      return _InputError.precision;
    }
    return null;
  }

  void _calculate() {
    final decimalSeparator = _decimalSeparator;
    final newErrors = <_DimensionField, _InputError>{};
    for (final entry in _controllers.entries) {
      final error = _validate(entry.value.text, decimalSeparator);
      if (error != null) newErrors[entry.key] = error;
    }
    if (newErrors.isNotEmpty) {
      AppHaptics.error();
      setState(() {
        _errors
          ..clear()
          ..addAll(newErrors);
      });
      _saveSession();
      return;
    }

    double value(_DimensionField field) => double.parse(
      normalizeDecimalInput(
        _controllers[field]!.text,
        decimalSeparator: decimalSeparator,
      )!,
    );
    final box = Dimensions(
      value(_DimensionField.boxLength),
      value(_DimensionField.boxWidth),
      value(_DimensionField.boxHeight),
    );
    final item = Dimensions(
      value(_DimensionField.itemLength),
      value(_DimensionField.itemWidth),
      value(_DimensionField.itemHeight),
    );
    AppHaptics.success();
    setState(() {
      _errors.clear();
      _setResult(box, item);
    });
    _saveSession();
  }

  void _reset() {
    FocusManager.instance.primaryFocus?.unfocus();
    for (final controller in _controllers.values) {
      controller.clear();
    }
    _saveTimer?.cancel();
    setState(() {
      _errors.clear();
      _results = null;
      _resultBox = null;
      _resultItem = null;
      _unit = 'cm';
    });
    unawaited(AppSessionStore.clear());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          AppLanguageMenu(
            locale: widget.locale,
            onSelected: widget.onLocaleChanged,
            tooltip: l10n.languageTooltip,
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The primary action stays pinned above the footer so it is always
          // within the first phone viewport, whatever the font or locale.
          SafeArea(
            top: false,
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: FilledButton.icon(
                      key: const ValueKey('calculate-fit'),
                      onPressed: _calculate,
                      icon: const Icon(Icons.calculate_outlined),
                      label: Text(l10n.calculateFit),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    flex: 2,
                    child: OutlinedButton(
                      key: const ValueKey('reset'),
                      onPressed: _reset,
                      child: Text(l10n.reset, textAlign: TextAlign.center),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            bottom: false,
            child: _Footer(
              designStyle: widget.designStyle,
              onDesignStyleChanged: widget.onDesignStyleChanged,
            ),
          ),
          const AdBanner(),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            Text(
              l10n.appDescription,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (_sessionLoaded && !_hasInput && _results == null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TryExampleButton(onPressed: _tryExample),
              )
            else
              const SizedBox(height: 12),
            _UnitSelector(unit: _unit, onSelected: _selectUnit),
            const SizedBox(height: 12),
            _DimensionSection(
              title: l10n.boxDimensions,
              icon: Icons.inventory_2_outlined,
              fields: const [
                _DimensionField.boxLength,
                _DimensionField.boxWidth,
                _DimensionField.boxHeight,
              ],
              controllers: _controllers,
              errors: _errors,
            ),
            const SizedBox(height: 12),
            _DimensionSection(
              title: l10n.itemDimensions,
              icon: Icons.view_in_ar_outlined,
              fields: const [
                _DimensionField.itemLength,
                _DimensionField.itemWidth,
                _DimensionField.itemHeight,
              ],
              controllers: _controllers,
              errors: _errors,
            ),
            if (_results case final results?) ...[
              const SizedBox(height: 24),
              _Results(
                results: results,
                unit: _unit,
                box: _resultBox!,
                item: _resultItem!,
              ),
            ],
            const SizedBox(height: 20),
            _Assumptions(),
          ],
        ),
      ),
    );
  }
}

const _units = ['mm', 'cm', 'in', 'none'];

class _UnitSelector extends StatelessWidget {
  const _UnitSelector({required this.unit, required this.onSelected});

  final String unit;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String label(String value) => switch (value) {
      'mm' => l10n.millimetres,
      'in' => l10n.inches,
      'none' => l10n.unitless,
      _ => l10n.centimetres,
    };
    return Row(
      children: [
        Icon(
          Icons.straighten,
          size: 20,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            l10n.unitLabel,
            style: Theme.of(context).textTheme.titleSmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: PopupMenuButton<String>(
            key: const ValueKey('unit-selector'),
            initialValue: unit,
            onSelected: onSelected,
            itemBuilder: (context) => [
              for (final value in _units)
                PopupMenuItem(value: value, child: Text(label(value))),
            ],
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(label(unit), overflow: TextOverflow.ellipsis),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.expand_more, size: 20),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DimensionSection extends StatelessWidget {
  const _DimensionSection({
    required this.title,
    required this.icon,
    required this.fields,
    required this.controllers,
    required this.errors,
  });

  final String title;
  final IconData icon;
  final List<_DimensionField> fields;
  final Map<_DimensionField, TextEditingController> controllers;
  final Map<_DimensionField, _InputError> errors;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Phones get one field per line so long labels and errors stay
            // readable; wide layouts keep the three dimensions side by side.
            LayoutBuilder(
              builder: (context, constraints) {
                final inputs = [
                  for (final field in fields)
                    _DimensionInput(
                      field: field,
                      controller: controllers[field]!,
                      error: errors[field],
                    ),
                ];
                if (constraints.maxWidth < 480) {
                  // Two columns on phones: labels get twice the width of a
                  // three-across row while the Calculate action stays within
                  // the first screen.
                  final cellWidth = (constraints.maxWidth - 8) / 2;
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final input in inputs)
                        SizedBox(width: cellWidth, child: input),
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var index = 0; index < inputs.length; index++) ...[
                      if (index > 0) const SizedBox(width: 8),
                      Expanded(child: inputs[index]),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DimensionInput extends StatelessWidget {
  const _DimensionInput({
    required this.field,
    required this.controller,
    required this.error,
  });

  final _DimensionField field;
  final TextEditingController controller;
  final _InputError? error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = switch (field) {
      _DimensionField.boxLength => l10n.boxLength,
      _DimensionField.boxWidth => l10n.boxWidth,
      _DimensionField.boxHeight => l10n.boxHeight,
      _DimensionField.itemLength => l10n.itemLength,
      _DimensionField.itemWidth => l10n.itemWidth,
      _DimensionField.itemHeight => l10n.itemHeight,
    };
    final errorText = switch (error) {
      _InputError.required => l10n.errorRequired,
      _InputError.positive => l10n.errorPositive,
      _InputError.number => l10n.errorNumber,
      _InputError.finite => l10n.errorFinite,
      _InputError.precision => l10n.errorPrecision,
      _InputError.limit => l10n.errorLimit,
      null => null,
    };
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return TextField(
      key: ValueKey(field.name),
      controller: controller,
      // Numeric technical input keeps signs and decimals in visual order.
      textDirection: TextDirection.ltr,
      textAlign: isRtl ? TextAlign.right : TextAlign.left,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      inputFormatters: [LengthLimitingTextInputFormatter(32)],
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: label,
        errorText: errorText,
        errorMaxLines: 3,
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({
    required this.results,
    required this.unit,
    required this.box,
    required this.item,
  });

  final List<FitResult> results;
  final String unit;
  final Dimensions box;
  final Dimensions item;

  /// Plain-text form of the dimensions and best fit for copy and share.
  String _summary(AppLocalizations l10n, String decimalSeparator) {
    String number(double value) =>
        formatMeasurement(value, decimalSeparator: decimalSeparator);
    String withUnit(String value) => unit == 'none' ? value : '$value $unit';
    String size(Dimensions value) => withUnit(
      '${number(value.length)} × ${number(value.width)} × ${number(value.height)}',
    );
    final lines = [l10n.summaryBox(size(box)), l10n.summaryItem(size(item))];
    final best = results.isEmpty ? null : results.first;
    if (best == null || best.total == BigInt.zero) {
      lines.add(l10n.nothingFits);
    } else {
      lines.addAll([
        l10n.summaryBestFit(size(best.orientation)),
        l10n.acrossLength(best.acrossLength),
        l10n.acrossWidth(best.acrossWidth),
        l10n.layers(best.layers),
        l10n.totalItems(best.total.toString()),
        l10n.unusedLength(withUnit(number(best.unusedLength))),
        l10n.unusedWidth(withUnit(number(best.unusedWidth))),
        l10n.unusedHeight(withUnit(number(best.unusedHeight))),
      ]);
    }
    return lines.join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final nothingFits = results.every((result) => result.total == BigInt.zero);
    final decimalSeparator = decimalSeparatorFor(
      Localizations.localeOf(context).toString(),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.resultsTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ResultActions(text: _summary(l10n, decimalSeparator)),
          ],
        ),
        if (nothingFits) ...[
          const SizedBox(height: 8),
          Material(
            color: Theme.of(context).colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                l10n.nothingFits,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 8),
        for (var index = 0; index < results.length; index++) ...[
          _ResultCard(result: results[index], isBest: index == 0, unit: unit),
          if (index != results.length - 1) const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.result,
    required this.isBest,
    required this.unit,
  });

  final FitResult result;
  final bool isBest;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final decimalSeparator = decimalSeparatorFor(
      Localizations.localeOf(context).toString(),
    );
    String dimension(double value) =>
        formatMeasurement(value, decimalSeparator: decimalSeparator);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    String measurement(double value) {
      final formatted = dimension(value);
      final text = unit == 'none' ? formatted : '$formatted $unit';
      // Isolate "value unit" so RTL sentences do not reorder it.
      return isRtl ? '\u2066$text\u2069' : text;
    }

    final orientation = result.orientation;
    return Card(
      color: isBest ? colorScheme.primaryContainer : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (isBest)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.bestFit,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                    ],
                  )
                else
                  Text(
                    l10n.orientation,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                Text(
                  '${dimension(orientation.length)} × ${dimension(orientation.width)} × ${dimension(orientation.height)}',
                  key: isBest ? const ValueKey('best-orientation') : null,
                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 16,
              runSpacing: 6,
              children: [
                Text(l10n.acrossLength(result.acrossLength)),
                Text(l10n.acrossWidth(result.acrossWidth)),
                Text(l10n.layers(result.layers)),
                Text(
                  l10n.totalItems(result.total.toString()),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(height: 18),
            Wrap(
              spacing: 16,
              runSpacing: 6,
              children: [
                Text(l10n.unusedLength(measurement(result.unusedLength))),
                Text(l10n.unusedWidth(measurement(result.unusedWidth))),
                Text(l10n.unusedHeight(measurement(result.unusedHeight))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Assumptions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      container: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.assumptionsTitle,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.assumptions,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.designStyle,
    required this.onDesignStyleChanged,
  });

  final String designStyle;
  final ValueChanged<String> onDesignStyleChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          AppAppearanceMenu(
            selectedStyle: designStyle,
            onSelected: onDesignStyleChanged,
            tooltip: l10n.appearanceTooltip,
            materialLabel: l10n.appearanceMaterial,
            flatLabel: l10n.appearanceFlat,
            softLabel: l10n.appearanceSoft,
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: const Icon(Icons.help_outline),
            tooltip: AppLocalizations.of(context).helpTooltip,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (context) => const HelpPage()),
              );
            },
          ),
          const SizedBox(width: 8),

          TextButton.icon(
            onPressed: () {
              unawaited(
                launchUrl(
                  Uri.parse(privacyPolicyUrl),
                  mode: LaunchMode.externalApplication,
                ),
              );
            },
            icon: const Icon(Icons.privacy_tip_outlined, size: 18),
            label: Text(l10n.privacyPolicy),
          ),
        ],
      ),
    );
  }
}
