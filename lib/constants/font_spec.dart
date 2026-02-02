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
    String? text,
    bool? isTextSoft,
    bool isTextBold = false,
    bool isNumeric = false,
    FontStyle fontStyle = FontStyle.normal,
    double? letterSpacing,
    String? fontFamily,
    Color? bgColor,
    bool useScreenUtil = true, // เพิ่ม flag สำหรับ ScreenUtil
    Color? textColor,
  }) {
    final soft = isTextSoft ?? softDefault;
    final color = textColor ?? _resolveColor(bgColor, soft);
    final font = fontFamily ?? _selectFont(text, isNumeric);

    // ถ้าใช้ ScreenUtil จะใช้ .sp กับ fontSize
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
    if (backgroundColor == null) return soft ? Colors.white70 : Colors.white;

    // ใช้ฟังก์ชันใหม่ที่ละเอียดกว่า
    return ColorUtils.getOptimalTextColor(backgroundColor, soft: soft);
  }

  /// เลือก font family ตามประเภทข้อความ
  String _selectFont(String? text, bool isNumeric) {
    if (text != null) return FontConstant.primaryFont;
    return isNumeric ? FontConstant.numberFont : FontConstant.primaryFont;
  }

  /// ล้าง cache ของ ColorUtils
  static void clearCache() => ColorUtils.clearCache();
}
