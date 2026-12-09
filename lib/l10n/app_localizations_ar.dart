// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مخطط ملاءمة الصندوق';

  @override
  String get appDescription =>
      'قارن الاتجاهات المحاذية بزاوية 90° لمعرفة عدد العناصر المستطيلة المتطابقة التي تتسع لها العلبة.';

  @override
  String get languageTooltip => 'اختيار اللغة';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get appearanceTooltip => 'اختيار المظهر';

  @override
  String get appearanceMaterial => 'مادي';

  @override
  String get appearanceFlat => 'مسطح';

  @override
  String get appearanceSoft => 'ناعم';

  @override
  String get unitLabel => 'الوحدة';

  @override
  String get millimetres => 'ملليمتر (mm)';

  @override
  String get centimetres => 'سنتيمتر (cm)';

  @override
  String get inches => 'بوصة (in)';

  @override
  String get unitless => 'بلا وحدة';

  @override
  String get boxDimensions => 'أبعاد الصندوق';

  @override
  String get itemDimensions => 'أبعاد العنصر';

  @override
  String get boxLength => 'طول الصندوق';

  @override
  String get boxWidth => 'عرض الصندوق';

  @override
  String get boxHeight => 'ارتفاع الصندوق';

  @override
  String get itemLength => 'طول العنصر';

  @override
  String get itemWidth => 'عرض العنصر';

  @override
  String get itemHeight => 'ارتفاع العنصر';

  @override
  String get calculateFit => 'حساب السعة';

  @override
  String get reset => 'إعادة الضبط';

  @override
  String get errorRequired => 'أدخل قيمة';

  @override
  String get errorPositive => 'أدخل رقمًا موجبًا';

  @override
  String get errorNumber => 'أدخل رقمًا صالحًا';

  @override
  String get errorFinite => 'أدخل رقمًا محدودًا';

  @override
  String get errorPrecision => 'استخدم 3 منازل عشرية كحد أقصى';

  @override
  String get errorLimit => 'أدخل 1,000,000,000 أو أقل';

  @override
  String get resultsTitle => 'نتائج الاتجاهات';

  @override
  String get bestFit => 'أفضل ملاءمة';

  @override
  String get orientation => 'الاتجاه';

  @override
  String acrossLength(int count) {
    return 'على امتداد الطول: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'على امتداد العرض: $count';
  }

  @override
  String layers(int count) {
    return 'الطبقات: $count';
  }

  @override
  String totalItems(String count) {
    return 'إجمالي العناصر: $count';
  }

  @override
  String unusedLength(String value) {
    return 'الطول غير المستخدم: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'العرض غير المستخدم: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'الارتفاع غير المستخدم: $value';
  }

  @override
  String get nothingFits => 'لا يتسع أي عنصر ضمن الأبعاد المدخلة';

  @override
  String get assumptionsTitle => 'قبل التعبئة';

  @override
  String get assumptions =>
      'يستخدم الأبعاد الداخلية القابلة للاستعمال وعناصر مستطيلة صلبة ومتطابقة ضمن شبكة محاذية بسيطة. لا يشمل الدوران المائل أو الضغط أو التداخل أو الفواصل أو الحشو أو سماكة الجدار أو حدود الحمولة أو أحجام العناصر المختلفة.';

  @override
  String get helpTooltip => 'المساعدة والدليل';

  @override
  String get helpTitle => 'دليل تخطيط التعبئة في الصناديق';

  @override
  String get helpProblemSolvedTitle => 'المشكلة التي يعالجها';

  @override
  String get helpProblemSolvedContent =>
      'يحسب عدد العناصر المستطيلة المتطابقة التي تتسع داخل صندوق مستطيل عندما توضع كلها بالاتجاه نفسه في شبكة مستقيمة. يجرّب كل اتجاه للعنصر بزاوية 90° ويرتّب الاتجاهات حسب إجمالي العناصر.';

  @override
  String get helpHowToUseTitle => 'طريقة الاستخدام';

  @override
  String get helpHowToUseContent =>
      'اختر وحدة إن أردت، ثم أدخل طول الصندوق وعرضه وارتفاعه وطول العنصر وعرضه وارتفاعه واضغط حساب السعة. استخدم الوحدة نفسها للقيم الست. يمسح زر إعادة الضبط القيم والنتائج والوحدة.';

  @override
  String get helpReadingResultsTitle => 'قراءة النتائج';

  @override
  String get helpReadingResultsContent =>
      'تعرض نتائج الاتجاهات كل اتجاه مختلف للعنصر بصيغة الطول × العرض × الارتفاع، مع أفضل ملاءمة أولًا. تعرض كل بطاقة قيم على امتداد الطول وعلى امتداد العرض والطبقات وإجمالي العناصر، والطول والعرض والارتفاع غير المستخدمة في الصندوق. إذا لم يتسع ولو عنصر واحد في أي اتجاه، تظهر رسالة بأنه لا يتسع أي عنصر.';

  @override
  String get helpExampleTitle => 'مثال توضيحي';

  @override
  String get helpExampleContent =>
      'الصندوق ‎100 × 60 × 40 cm، والعنصر ‎30 × 20 × 10 cm.\nأفضل ملاءمة: ‎20 × 30 × 10 — على امتداد الطول: 5، على امتداد العرض: 2، الطبقات: 4، إجمالي العناصر: 40. الطول والعرض والارتفاع غير المستخدمة كلها ‎0 cm. أما الاتجاه ‎30 × 20 × 10 فيتسع لـ 36 فقط.';

  @override
  String get helpLimitsTitle => 'التحقق والقيود';

  @override
  String get helpLimitsContent =>
      'القيم الست كلها مطلوبة. يجب أن تكون كل قيمة عددًا موجبًا لا يزيد على ‎1,000,000,000 وبثلاث منازل عشرية كحد أقصى. اكتب الكسور العشرية بنقطة مثل ‎8.5‎ أو بالفاصلة العشرية العربية مثل ‎٨٫٥‎، ويمكن إدخال الأرقام العربية الهندية. لا تستخدم فواصل الآلاف: اكتب ‎1000‎ وليس ‎1,000‎ أو ‎1 000‎، ولا تجمع بين النقطة والفاصلة. تُعامل العناصر على أنها صلبة ومتطابقة وموضوعة كلها بالاتجاه نفسه في شبكة مستقيمة: لا اتجاهات مختلطة أو مائلة، ولا حشوات، ولا سماكة جدران، ولا وزن أو قابلية كسر. الوحدة لتسمية النتائج فقط ولا تُحوَّل القيم.';

  @override
  String get helpDataAndPrivacyTitle => 'البيانات المحلية والإعلانات';

  @override
  String get helpDataAndPrivacyContent =>
      'تتم الحسابات على جهازك ولا يرسل التطبيق أي شيء من تلقاء نفسه. لا تغادر الأبعاد والنتيجة جهازك إلا إذا ضغطت على «نسخ النتيجة» أو «مشاركة النتيجة» واخترت بنفسك أين تلصقها أو ترسلها. تُحفظ آخر الأبعاد والوحدة والنتيجة على هذا الجهاز وتُستعاد في المرة التالية، ويحذفها زر إعادة الضبط. وتُحفظ على الجهاز أيضًا اللغة والمظهر اللذان اخترتهما. يظهر إعلان بانر قياسي أسفل الشاشة ويحتاج إلى اتصال بالإنترنت.';

  @override
  String get adPrivacyOptions => 'خيارات خصوصية الإعلانات';

  @override
  String get adPrivacyError =>
      'خيارات الخصوصية غير متاحة. يُرجى المحاولة لاحقًا.';

  @override
  String get copyResultTooltip => 'نسخ النتيجة';

  @override
  String get shareResultTooltip => 'مشاركة النتيجة';

  @override
  String get resultCopied => 'تم نسخ النتيجة';

  @override
  String get tryExample => 'تجربة المثال';

  @override
  String summaryBox(String value) {
    return 'أبعاد الصندوق: $value';
  }

  @override
  String summaryItem(String value) {
    return 'أبعاد العنصر: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'أفضل ملاءمة: $value';
  }
}
