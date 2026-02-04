import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';
import 'package:push_notification/constants/app_size_constant.dart';
import 'package:push_notification/constants/color_constant.dart';
import 'package:push_notification/views/widgets/custom_inkwell_widget.dart';

class ChipsWidget extends StatelessWidget {
  final List<Map<String, String>> chips;
  final Function(String) onSelected;
  final String? selectedChip;

  const ChipsWidget({super.key, required this.chips, required this.onSelected, this.selectedChip});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children:
            chips.map((chip) {
              final chipName = chip['name'] ?? '';
              final isSelected = selectedChip == chipName;
              return Padding(
                padding: const EdgeInsets.only(right: 6.0),
                // child: ActionChip(
                //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
                //   // padding: const EdgeInsets.all(8.0),
                //   backgroundColor: isSelected ? ColorConstant.primaryColor : Colors.white,
                //   avatar: Image.asset(chip['icon'] ?? '', width: 14, height: 14, color: isSelected ? Colors.white : Colors.black),
                //   label: Text(
                //     chipName,
                //     style: TextStyle(fontSize: 14, color: isSelected ? ColorConstant.backgroundColor : ColorConstant.textColor, fontWeight: FontWeight.normal),
                //   ),
                //   onPressed: () => onSelected(chipName),
                // ),
                child: CustomInkWelWidget(
                  onTap: () => onSelected(chipName),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: isSelected ? ColorConstant.primaryColor : Colors.white,
                      borderRadius: BorderRadius.circular(AppSizesConstant.radiusLg.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          padding: const EdgeInsets.all(6.0),
                          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey.shade100),
                          child: Image.asset(chip['icon'] ?? '', color: isSelected ? ColorConstant.primaryColor : ColorConstant.textColor),
                        ),
                        const SizedBox(width: 6.0),
                        AutoSizeText(chipName, style: AppFontSpecs.small.adaptive(textColor: isSelected ? Colors.white : ColorConstant.textColor)),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
