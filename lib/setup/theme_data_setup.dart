import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';
import 'package:push_notification/constants/app_size_constant.dart';
import 'package:push_notification/constants/border_radius_constant.dart';
import 'package:push_notification/constants/color_constant.dart';
import 'package:push_notification/constants/font_constant.dart';

ThemeData themeDataSetUp() {
  return ThemeData(
    primaryColor: ColorConstant.primaryColor,
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: ColorConstant.primaryColor,
      secondary: ColorConstant.secondaryColor,
      error: ColorConstant.hangUpButtonColor,
      surface: ColorConstant.backgroundColor,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    fontFamily: FontConstant.primaryFont,

    snackBarTheme: SnackBarThemeData(
      contentTextStyle: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
      backgroundColor: Colors.black87,
      elevation: 0,
      insetPadding: const EdgeInsets.all(22),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12))),
    ),

    // App Bar
    appBarTheme: AppBarTheme(
      titleTextStyle: AppFontSpecs.h18.adaptive(fontFamily: FontConstant.primaryFont),
      elevation: 0,
      titleSpacing: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: ColorConstant.primaryColor),
      backgroundColor: Colors.transparent,
      foregroundColor: ColorConstant.primaryColor,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
    ),

    // Button Theme
    buttonTheme: ButtonThemeData(
      buttonColor: ColorConstant.primaryColor,
      textTheme: ButtonTextTheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(ColorConstant.primaryColor),
        foregroundColor: WidgetStateProperty.all(ColorConstant.backgroundColor),
        textStyle: WidgetStateProperty.all(AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont)),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r))),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(ColorConstant.primaryColor),
        textStyle: WidgetStateProperty.all(AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont)),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r))),
        side: WidgetStateProperty.all(BorderSide(color: ColorConstant.primaryColor)),
      ),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorConstant.backgroundColor,
      foregroundColor: ColorConstant.primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(BorderRadiusConstant.defaultRadius)),
    ),

    // Icon Theme
    iconTheme: const IconThemeData(color: ColorConstant.primaryColor, size: 24.0),

    // Divider Theme
    dividerTheme: DividerThemeData(color: ColorConstant.primaryColor.withAlpha(20), thickness: 1),

    // Text Theme
    textTheme: TextTheme(
      displayLarge: AppFontSpecs.display.adaptive(fontFamily: FontConstant.primaryFont),
      displayMedium: AppFontSpecs.h24.adaptive(fontFamily: FontConstant.primaryFont),
      displaySmall: AppFontSpecs.h22.adaptive(fontFamily: FontConstant.primaryFont),
      headlineLarge: AppFontSpecs.h20.adaptive(fontFamily: FontConstant.primaryFont),
      headlineMedium: AppFontSpecs.h18.adaptive(fontFamily: FontConstant.primaryFont),
      headlineSmall: AppFontSpecs.title.adaptive(fontFamily: FontConstant.primaryFont),
      titleLarge: AppFontSpecs.h18.adaptive(fontFamily: FontConstant.primaryFont),
      titleMedium: AppFontSpecs.title.adaptive(fontFamily: FontConstant.primaryFont),
      titleSmall: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
      bodyLarge: AppFontSpecs.title.adaptive(fontFamily: FontConstant.primaryFont),
      bodyMedium: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
      bodySmall: AppFontSpecs.small.adaptive(fontFamily: FontConstant.primaryFont),
      labelLarge: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
      labelMedium: AppFontSpecs.small.adaptive(fontFamily: FontConstant.primaryFont),
      labelSmall: AppFontSpecs.caption.adaptive(fontFamily: FontConstant.primaryFont),
    ),

    // Card Theme
    cardTheme: CardTheme(color: ColorConstant.primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 2),

    // Dialog Theme
    dialogTheme: DialogTheme(
      backgroundColor: ColorConstant.primaryColor,
      titleTextStyle: AppFontSpecs.title.adaptive(fontFamily: FontConstant.primaryFont, isTextBold: true),
      contentTextStyle: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: ColorConstant.backgroundColor,
      unselectedItemColor: ColorConstant.primaryColor,
      backgroundColor: ColorConstant.primaryColor,
      elevation: 0,
    ),

    bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.transparent),

    // Tooltip Theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)),
      textStyle: AppFontSpecs.caption.adaptive(fontFamily: FontConstant.primaryFont),
    ),

    // Tab Bar Theme
    tabBarTheme: TabBarTheme(
      labelColor: ColorConstant.backgroundColor,
      unselectedLabelColor: ColorConstant.primaryColor.withAlpha(70),
      indicatorColor: ColorConstant.backgroundColor,
      labelStyle: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
      unselectedLabelStyle: AppFontSpecs.body.adaptive(fontFamily: FontConstant.primaryFont),
    ),

    // Progress Indicator Theme
    progressIndicatorTheme: ProgressIndicatorThemeData(color: ColorConstant.primaryColor, linearTrackColor: ColorConstant.primaryColor.withAlpha(76)),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorConstant.backgroundColor,
      hintStyle: TextStyle(color: ColorConstant.textColor.withAlpha(153), fontFamily: FontConstant.primaryFont),
      labelStyle: TextStyle(color: ColorConstant.textColor, fontFamily: FontConstant.primaryFont),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r), borderSide: BorderSide(color: ColorConstant.primaryColor)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r),
        borderSide: BorderSide(color: ColorConstant.primaryColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r),
        borderSide: BorderSide(color: ColorConstant.primaryColor, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r),
        borderSide: BorderSide(color: ColorConstant.hangUpButtonColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r),
        borderSide: BorderSide(color: ColorConstant.hangUpButtonColor, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizesConstant.radiusSm.r),
        borderSide: BorderSide(color: ColorConstant.secondaryColor.withAlpha(76)),
      ),
    ),

    // Radio Theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return ColorConstant.primaryColor;
        }
        return ColorConstant.primaryColor.withAlpha(153);
      }),
    ),
  );
}
