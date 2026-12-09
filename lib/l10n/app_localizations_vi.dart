// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Trình tính xếp hộp';

  @override
  String get appDescription =>
      'So sánh các hướng thẳng hàng 90° để biết có thể xếp bao nhiêu vật phẩm hình hộp giống nhau vào hộp.';

  @override
  String get languageTooltip => 'Chọn ngôn ngữ';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get appearanceTooltip => 'Chọn giao diện';

  @override
  String get appearanceMaterial => 'Vật liệu';

  @override
  String get appearanceFlat => 'Phẳng';

  @override
  String get appearanceSoft => 'Mềm mại';

  @override
  String get unitLabel => 'Đơn vị';

  @override
  String get millimetres => 'Milimét (mm)';

  @override
  String get centimetres => 'Xentimét (cm)';

  @override
  String get inches => 'Inch (in)';

  @override
  String get unitless => 'Không đơn vị';

  @override
  String get boxDimensions => 'Kích thước hộp';

  @override
  String get itemDimensions => 'Kích thước vật phẩm';

  @override
  String get boxLength => 'Chiều dài hộp';

  @override
  String get boxWidth => 'Chiều rộng hộp';

  @override
  String get boxHeight => 'Chiều cao hộp';

  @override
  String get itemLength => 'Chiều dài vật phẩm';

  @override
  String get itemWidth => 'Chiều rộng vật phẩm';

  @override
  String get itemHeight => 'Chiều cao vật phẩm';

  @override
  String get calculateFit => 'Tính sức chứa';

  @override
  String get reset => 'Đặt lại';

  @override
  String get errorRequired => 'Hãy nhập giá trị';

  @override
  String get errorPositive => 'Hãy nhập số dương';

  @override
  String get errorNumber => 'Hãy nhập số hợp lệ';

  @override
  String get errorFinite => 'Hãy nhập số hữu hạn';

  @override
  String get errorPrecision => 'Chỉ dùng tối đa 3 chữ số thập phân';

  @override
  String get errorLimit => 'Hãy nhập không quá 1.000.000.000';

  @override
  String get resultsTitle => 'Kết quả theo hướng';

  @override
  String get bestFit => 'Cách xếp tốt nhất';

  @override
  String get orientation => 'Hướng';

  @override
  String acrossLength(int count) {
    return 'Theo chiều dài: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Theo chiều rộng: $count';
  }

  @override
  String layers(int count) {
    return 'Số lớp: $count';
  }

  @override
  String totalItems(String count) {
    return 'Tổng vật phẩm: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Chiều dài còn lại: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Chiều rộng còn lại: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Chiều cao còn lại: $value';
  }

  @override
  String get nothingFits => 'Không có vật phẩm nào vừa với kích thước đã nhập';

  @override
  String get assumptionsTitle => 'Trước khi đóng gói';

  @override
  String get assumptions =>
      'Sử dụng kích thước trong lòng hộp có thể dùng và các vật phẩm hình hộp cứng giống nhau trên lưới thẳng hàng đơn giản. Không tính xoay nghiêng, nén, lồng nhau, vách ngăn, lớp đệm, độ dày thành hộp, giới hạn tải hoặc nhiều kích thước vật phẩm.';

  @override
  String get helpTooltip => 'Trợ giúp & Hướng dẫn';

  @override
  String get helpTitle => 'Hướng dẫn lập kế hoạch đóng hộp';

  @override
  String get helpProblemSolvedTitle => 'Vấn đề giải quyết';

  @override
  String get helpProblemSolvedContent =>
      'Tính số vật phẩm hình hộp giống nhau xếp vừa trong một hộp hình hộp khi tất cả được đặt cùng một hướng theo lưới thẳng hàng. Ứng dụng thử mọi hướng xoay 90° của vật phẩm và sắp xếp theo tổng vật phẩm.';

  @override
  String get helpHowToUseTitle => 'Cách sử dụng';

  @override
  String get helpHowToUseContent =>
      'Chọn đơn vị nếu muốn, nhập chiều dài, chiều rộng, chiều cao của hộp và của vật phẩm, rồi nhấn Tính sức chứa. Dùng cùng một đơn vị cho cả sáu giá trị. Đặt lại sẽ xóa giá trị, kết quả và đơn vị.';

  @override
  String get helpReadingResultsTitle => 'Đọc kết quả';

  @override
  String get helpReadingResultsContent =>
      'Kết quả theo hướng liệt kê từng hướng khác nhau của vật phẩm dưới dạng dài × rộng × cao, Cách xếp tốt nhất đứng đầu. Mỗi thẻ cho biết Theo chiều dài, Theo chiều rộng, Số lớp, Tổng vật phẩm cùng chiều dài, chiều rộng và chiều cao còn lại trong hộp. Nếu không hướng nào chứa được dù chỉ một vật phẩm, sẽ có thông báo không có vật phẩm nào vừa.';

  @override
  String get helpExampleTitle => 'Ví dụ';

  @override
  String get helpExampleContent =>
      'Hộp 100 × 60 × 40 cm, vật phẩm 30 × 20 × 10 cm.\nCách xếp tốt nhất: 20 × 30 × 10 — Theo chiều dài: 5, Theo chiều rộng: 2, Số lớp: 4, Tổng vật phẩm: 40. Chiều dài, chiều rộng và chiều cao còn lại đều là 0 cm. Hướng 30 × 20 × 10 chỉ chứa được 36.';

  @override
  String get helpLimitsTitle => 'Xác thực & Giới hạn';

  @override
  String get helpLimitsContent =>
      'Cả sáu giá trị đều bắt buộc. Mỗi giá trị phải là số dương không quá 1.000.000.000, tối đa 3 chữ số thập phân. Dùng dấu phẩy cho phần thập phân, ví dụ 8,5. Không dùng dấu phân cách hàng nghìn: nhập 1000, không phải 1.000 hay 1 000, và không trộn dấu chấm với dấu phẩy. Vật phẩm được coi là cứng và giống hệt nhau, tất cả cùng một hướng trong lưới thẳng: không tính hướng trộn lẫn hoặc đặt nghiêng, vật liệu đệm, độ dày thành hộp, trọng lượng hay độ dễ vỡ. Đơn vị chỉ dùng để ghi nhãn kết quả; giá trị không được quy đổi.';

  @override
  String get helpDataAndPrivacyTitle => 'Dữ liệu cục bộ & Quảng cáo';

  @override
  String get helpDataAndPrivacyContent =>
      'Việc tính toán diễn ra trên thiết bị của bạn và ứng dụng không tự gửi đi bất cứ thứ gì. Kích thước và kết quả chỉ rời khỏi thiết bị khi bạn nhấn “Sao chép kết quả” hoặc “Chia sẻ kết quả” và tự chọn nơi dán hoặc gửi. Kích thước, đơn vị và kết quả gần nhất được lưu trên thiết bị này và khôi phục vào lần sau; Đặt lại sẽ xóa chúng. Ngôn ngữ và giao diện bạn chọn cũng được lưu trên thiết bị. Một quảng cáo biểu ngữ tiêu chuẩn hiển thị ở cuối màn hình và cần kết nối internet.';

  @override
  String get adPrivacyOptions => 'Tùy chọn quyền riêng tư quảng cáo';

  @override
  String get adPrivacyError =>
      'Tùy chọn quyền riêng tư hiện không khả dụng. Vui lòng thử lại sau.';

  @override
  String get copyResultTooltip => 'Sao chép kết quả';

  @override
  String get shareResultTooltip => 'Chia sẻ kết quả';

  @override
  String get resultCopied => 'Đã sao chép kết quả';

  @override
  String get tryExample => 'Thử ví dụ';

  @override
  String summaryBox(String value) {
    return 'Kích thước hộp: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Kích thước vật phẩm: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Cách xếp tốt nhất: $value';
  }
}
