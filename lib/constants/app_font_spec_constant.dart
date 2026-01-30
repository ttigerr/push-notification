

import 'package:push_notification/constants/font_spec.dart';

/// Typography specifications สำหรับแอป (Material Design 3)
class AppFontSpecs {
  AppFontSpecs._();

  /// ข้อความอธิบาย, หมายเหตุ, ขนาดเล็ก 11 px
  static const caption = FontSpec(11, 1.4, softDefault: true);

  /// ข้อความเสริม, ข้อมูลรอง, ขนาดเล็ก 12 px
  static const small = FontSpec(12, 1.5);

  /// เนื้อหาหลัก, ขนาดเล็ก 14 px
  static const body = FontSpec(14, 1.5);

  /// หัวข้อหลัก, ขนาดเล็ก 16 px
  static const title = FontSpec(16, 1.4);

  /// หัวข้อระดับ 4, ขนาดเล็ก 18 px
  static const h18 = FontSpec(18, 1.3);

  /// หัวข้อระดับ 3, ขนาดเล็ก 20 px
  static const h20 = FontSpec(20, 1.2);

  /// หัวข้อระดับ 2, ขนาดเล็ก 22 px
  static const h22 = FontSpec(22, 1.15);

  /// หัวข้อระดับ 1, ขนาดเล็ก 24 px
  static const h24 = FontSpec(24, 1.1);

  /// ข้อความเด่น, หัวข้อใหญ่, ขนาดเล็ก 28 px
  static const display = FontSpec(28, 1.05);
}
