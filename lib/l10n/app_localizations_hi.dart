// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'बॉक्स फ़िट योजनाकार';

  @override
  String get appDescription =>
      'देखें कि 90° पर संरेखित दिशाओं में एक जैसे आयताकार सामान के कितने टुकड़े बॉक्स में आते हैं।';

  @override
  String get languageTooltip => 'भाषा चुनें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get appearanceTooltip => 'रूप चुनें';

  @override
  String get appearanceMaterial => 'मटेरियल';

  @override
  String get appearanceFlat => 'समतल';

  @override
  String get appearanceSoft => 'कोमल';

  @override
  String get unitLabel => 'इकाई';

  @override
  String get millimetres => 'मिलीमीटर (mm)';

  @override
  String get centimetres => 'सेंटीमीटर (cm)';

  @override
  String get inches => 'इंच (in)';

  @override
  String get unitless => 'बिना इकाई';

  @override
  String get boxDimensions => 'बॉक्स के माप';

  @override
  String get itemDimensions => 'सामान के माप';

  @override
  String get boxLength => 'बॉक्स की लंबाई';

  @override
  String get boxWidth => 'बॉक्स की चौड़ाई';

  @override
  String get boxHeight => 'बॉक्स की ऊँचाई';

  @override
  String get itemLength => 'सामान की लंबाई';

  @override
  String get itemWidth => 'सामान की चौड़ाई';

  @override
  String get itemHeight => 'सामान की ऊँचाई';

  @override
  String get calculateFit => 'क्षमता निकालें';

  @override
  String get reset => 'रीसेट करें';

  @override
  String get errorRequired => 'मान दर्ज करें';

  @override
  String get errorPositive => 'धनात्मक संख्या दर्ज करें';

  @override
  String get errorNumber => 'मान्य संख्या दर्ज करें';

  @override
  String get errorFinite => 'सीमित संख्या दर्ज करें';

  @override
  String get errorPrecision => 'अधिकतम 3 दशमलव स्थान रखें';

  @override
  String get errorLimit => '1,000,000,000 या कम दर्ज करें';

  @override
  String get resultsTitle => 'दिशा के परिणाम';

  @override
  String get bestFit => 'सबसे अच्छा फ़िट';

  @override
  String get orientation => 'दिशा';

  @override
  String acrossLength(int count) {
    return 'लंबाई की ओर: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'चौड़ाई की ओर: $count';
  }

  @override
  String layers(int count) {
    return 'परतें: $count';
  }

  @override
  String totalItems(String count) {
    return 'कुल सामान: $count';
  }

  @override
  String unusedLength(String value) {
    return 'बची लंबाई: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'बची चौड़ाई: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'बची ऊँचाई: $value';
  }

  @override
  String get nothingFits => 'दर्ज मापों में कुछ भी फ़िट नहीं होता';

  @override
  String get assumptionsTitle => 'पैक करने से पहले';

  @override
  String get assumptions =>
      'बॉक्स के उपयोग योग्य अंदरूनी माप और सरल संरेखित ग्रिड में रखे एक जैसे कठोर आयताकार सामान माने जाते हैं। तिरछा घुमाव, दबाव, एक-दूसरे में रखना, विभाजक, पैडिंग, दीवार की मोटाई, भार सीमा या अलग-अलग आकार शामिल नहीं हैं।';

  @override
  String get helpTooltip => 'सहायता और मार्गदर्शिका';

  @override
  String get helpTitle => 'बॉक्स फिट प्लानर मार्गदर्शिका';

  @override
  String get helpProblemSolvedTitle => 'समस्या का समाधान';

  @override
  String get helpProblemSolvedContent =>
      'जब सारा सामान एक ही दिशा में सीधी ग्रिड में रखा जाए, तब यह बताता है कि एक जैसे आयताकार सामान एक आयताकार बॉक्स में कितने आएँगे। यह सामान की हर 90° दिशा आज़माता है और उन्हें कुल सामान के हिसाब से क्रम में रखता है।';

  @override
  String get helpHowToUseTitle => 'उपयोग कैसे करें';

  @override
  String get helpHowToUseContent =>
      'चाहें तो इकाई चुनें, फिर बॉक्स और सामान की लंबाई, चौड़ाई और ऊँचाई दर्ज करें और क्षमता निकालें पर टैप करें। छहों मानों के लिए एक ही इकाई इस्तेमाल करें। रीसेट करें से मान, परिणाम और इकाई साफ़ हो जाते हैं।';

  @override
  String get helpReadingResultsTitle => 'परिणाम कैसे समझें';

  @override
  String get helpReadingResultsContent =>
      'दिशा के परिणाम में सामान की हर अलग दिशा लंबाई × चौड़ाई × ऊँचाई के रूप में दिखती है, और सबसे अच्छा फ़िट सबसे ऊपर होता है। हर कार्ड में लंबाई की ओर, चौड़ाई की ओर, परतें, कुल सामान और बॉक्स में बची लंबाई, चौड़ाई और ऊँचाई दिखती है। अगर किसी भी दिशा में एक भी सामान नहीं आता, तो कुछ भी फ़िट न होने की सूचना दिखती है।';

  @override
  String get helpExampleTitle => 'उदाहरण';

  @override
  String get helpExampleContent =>
      'बॉक्स 100 × 60 × 40 cm, सामान 30 × 20 × 10 cm।\nसबसे अच्छा फ़िट: 20 × 30 × 10 — लंबाई की ओर: 5, चौड़ाई की ओर: 2, परतें: 4, कुल सामान: 40। बची लंबाई, चौड़ाई और ऊँचाई सभी 0 cm हैं। 30 × 20 × 10 दिशा में सिर्फ़ 36 आते हैं।';

  @override
  String get helpLimitsTitle => 'सत्यापन और सीमाएं';

  @override
  String get helpLimitsContent =>
      'छहों मान ज़रूरी हैं। हर मान 1,000,000,000 तक की धनात्मक संख्या होना चाहिए, जिसमें अधिकतम 3 दशमलव स्थान हों। दशमलव के लिए बिंदु लगाएँ, जैसे 8.5; देवनागरी अंक, जैसे ८.५, भी स्वीकार हैं। हज़ार के विभाजक न लगाएँ: 1,000 या 1 000 नहीं, 1000 लिखें, और बिंदु व अल्पविराम को एक साथ न मिलाएँ। सामान को कठोर और एक जैसा माना जाता है, सब एक ही दिशा में सीधी ग्रिड में: मिली-जुली या तिरछी दिशाएँ, पैडिंग, दीवार की मोटाई, वज़न या नाज़ुकपन शामिल नहीं हैं। इकाई सिर्फ़ परिणामों पर लेबल लगाती है; मान बदले नहीं जाते।';

  @override
  String get helpDataAndPrivacyTitle => 'स्थानीय डेटा और विज्ञापन';

  @override
  String get helpDataAndPrivacyContent =>
      'गणना आपके डिवाइस पर होती है और ऐप अपने आप कुछ भी नहीं भेजता। आपके माप और परिणाम डिवाइस से तभी बाहर जाते हैं जब आप “परिणाम कॉपी करें” या “परिणाम साझा करें” पर टैप करके ख़ुद चुनते हैं कि उन्हें कहाँ चिपकाना या भेजना है। आपके आख़िरी माप, इकाई और परिणाम इसी डिवाइस पर सहेजे जाते हैं और अगली बार वापस दिखते हैं; रीसेट करें उन्हें हटा देता है। आपकी चुनी हुई भाषा और रूप भी डिवाइस पर सहेजे जाते हैं। स्क्रीन के नीचे एक सामान्य बैनर विज्ञापन दिखता है, जिसके लिए इंटरनेट कनेक्शन चाहिए।';

  @override
  String get adPrivacyOptions => 'विज्ञापन निजता विकल्प';

  @override
  String get adPrivacyError =>
      'निजता विकल्प उपलब्ध नहीं हैं। कृपया बाद में फिर कोशिश करें।';

  @override
  String get copyResultTooltip => 'परिणाम कॉपी करें';

  @override
  String get shareResultTooltip => 'परिणाम साझा करें';

  @override
  String get resultCopied => 'परिणाम कॉपी हो गया';

  @override
  String get tryExample => 'उदाहरण आज़माएँ';

  @override
  String summaryBox(String value) {
    return 'बॉक्स के माप: $value';
  }

  @override
  String summaryItem(String value) {
    return 'सामान के माप: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'सबसे अच्छा फ़िट: $value';
  }
}
