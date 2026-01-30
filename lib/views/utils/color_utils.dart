import 'package:flutter/material.dart';

class ColorUtils {
  ColorUtils._();

  static Color currencyV2(String? currency) {
    if (currency == 'THB') return Colors.redAccent;
    if (currency == 'USD') return const Color.fromARGB(255, 5, 117, 63);
    if (currency == 'CNY') return Colors.orangeAccent;

    return Colors.blueAccent;
  }

  static Future<List<String>> saveColorList(List<Color> colorList) async {
    List<String> colorStringList = colorList.map((color) => color.toARGB32().toString()).toList();
    return colorStringList;
  }

  static Future<List<Color>> getColorList(List<String> colorStringList) async {
    return colorStringList.map((colorString) => Color(int.parse(colorString))).toList();
  }

  static final Map<int, bool> _cache = <int, bool>{};

  /// ตรวจสอบว่าสีเป็นสีมืดหรือไม่ (with caching)
  static bool isDark(Color color) {
    final key = color.toARGB32();
    return _cache.putIfAbsent(key, () {
      if (_cache.length > 100) _cache.clear();

      // ปรับเกณฑ์ให้เหมาะสมกับสี grey
      // Grey (0.46) จะถือว่าเป็นสี "สว่าง" และใช้ตัวอักษรสีดำ
      return color.computeLuminance() < 0.4;
    });
  }

  /// ตัดสินใจสีตัวอักษรที่เหมาะสมกับพื้นหลัง (ละเอียดกว่า)
  static Color getOptimalTextColor(Color backgroundColor, {bool soft = false}) {
    final luminance = backgroundColor.computeLuminance();

    // กรณีสีเทา (luminance 0.3-0.6) ให้เลือกตัวอักษรสีดำ
    if (luminance >= 0.3 && luminance <= 0.6) {
      return soft ? Colors.black87 : Colors.black;
    }

    // กรณีสีมืดมาก (< 0.3)
    if (luminance < 0.3) {
      return soft ? Colors.white70 : Colors.white;
    }

    // กรณีสีสว่างมาก (> 0.6)
    return soft ? Colors.black54 : Colors.black;
  }

  /// ล้าง cache
  static void clearCache() => _cache.clear();

  // static statusColor(String? status) {
  //   switch (status?.toLowerCase()) {
  //     case 'pending':
  //       return ColorConstant.statusPending;
  //     case 'completed':
  //       return ColorConstant.statusCompleted;
  //     case 'approved':
  //       return ColorConstant.statusApproving;
  //     case 'failed':
  //       return ColorConstant.statusFailed;
  //     default:
  //       return ColorConstant.statusCompleted;
  //   }
  // }
}
