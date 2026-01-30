import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:push_notification/constants/font_constant.dart';
import 'package:push_notification/views/utils/color_utils.dart';

/// Font specification with adaptive styling
class FontSpec {
  final double size;
  final double height;
  final bool softDefault;

  const FontSpec(this.size, this.height, {this.softDefault = false});

  /// สร้าง TextStyle ที่ปรับตัวตามสีพื้นหลัง และใช้ ScreenUtil
  TextStyle adaptive({
    bool? isTextSoft,
    bool isTextBold = false,
    bool isNumeric = false,
    FontStyle fontStyle = FontStyle.normal,
    double? letterSpacing,
    String? fontFamily,
    Color? backgroundColor,
    bool useScreenUtil = true,
  }) {
    final soft = isTextSoft ?? softDefault;
    final color = _resolveColor(backgroundColor, soft);
    final font = fontFamily ?? _selectFont(isNumeric);

    final fontSize = useScreenUtil ? size.sp : size;

    return TextStyle(
      color: color,
      fontSize: fontSize,
      height: height,
      fontWeight: isTextBold ? FontWeight.bold : FontWeight.normal,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
      fontFamily: font,
    );
  }

  /// เลือกสีข้อความตามพื้นหลัง
  Color _resolveColor(Color? backgroundColor, bool soft) {
    if (backgroundColor == null) {
      return soft ? Colors.black54 : Colors.black;
    }

    // ใช้ฟังก์ชันใหม่ที่ละเอียดกว่า
    return ColorUtils.getOptimalTextColor(backgroundColor, soft: soft);
  }

  /// เลือก font family ตามประเภทข้อความ
  String _selectFont(bool isNumeric) {
    return isNumeric ? FontConstant.numberFont : FontConstant.primaryFont;
  }

  /// ล้าง cache ของ ColorUtils
  static void clearCache() => ColorUtils.clearCache();
}
