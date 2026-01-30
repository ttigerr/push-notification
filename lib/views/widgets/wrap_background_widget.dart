import 'package:flutter/material.dart';
import 'package:push_notification/constants/color_constant.dart';

class WrapBackgroundWidget extends StatelessWidget {
  const WrapBackgroundWidget({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
        child: Scaffold(
          backgroundColor: ColorConstant.primaryColor, // Your blue color
          body: child,
        ),
      ),
    );
  }
}
