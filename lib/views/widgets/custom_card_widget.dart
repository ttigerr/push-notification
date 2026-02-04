import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:push_notification/constants/app_size_constant.dart';

class CustomCardWidget extends StatelessWidget {
  const CustomCardWidget({super.key, this.color, this.child});
  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizesConstant.cardMdPadding),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppSizesConstant.radiusLg.r), color: color),
      child: child,
    );
  }
}
