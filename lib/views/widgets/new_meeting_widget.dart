import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';
import 'package:push_notification/constants/app_size_constant.dart';
import 'package:push_notification/constants/chips_menu_constant.dart';
import 'package:push_notification/constants/color_constant.dart';
import 'package:push_notification/views/widgets/custom_card_widget.dart';
import 'package:push_notification/views/widgets/custom_inkwell_widget.dart';
import 'package:push_notification/views/widgets/overlap_avatar_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class NewMeetingWidget extends StatefulWidget {
  const NewMeetingWidget({super.key});

  @override
  State<NewMeetingWidget> createState() => _NewMeetingWidgetState();
}

class _NewMeetingWidgetState extends State<NewMeetingWidget> {
  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('MMMM dd, yyyy').format(DateTime.now());
    final users = ChipsMenuConstant().userLists;
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppSizesConstant.md.h),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.0), color: ColorConstant.primaryColor),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
                    decoration: BoxDecoration(color: ColorConstant.secondaryButtonColor, borderRadius: BorderRadius.circular(20.0)),
                    alignment: Alignment.topRight,
                    child: AutoSizeText(formattedDate.toString(), style: AppFontSpecs.small.adaptive(textColor: Colors.white)),
                  ),
                  CustomInkWelWidget(
                    onTap: () {},
                    child: CircleAvatar(radius: 16, backgroundColor: Colors.white, child: Icon(Icons.more_horiz, color: ColorConstant.primaryColor, size: 24)),
                  ),
                ],
              ),
              SizedBox(height: AppSizesConstant.sm.h),
              AutoSizeText(
                'Create or join a channel',
                style: AppFontSpecs.h18.adaptive(isTextBold: true, textColor: ColorConstant.backgroundColor),
                textAlign: TextAlign.left,
              ).alignment(Alignment.centerLeft),
              AutoSizeText(
                'Connect, collaborate, and communicate from anywhere.',
                style: AppFontSpecs.body.adaptive(textColor: ColorConstant.backgroundColor),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: AppSizesConstant.sm.h),
              CustomInkWelWidget(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.white),
                  child: AutoSizeText('New meeting', style: AppFontSpecs.body.adaptive(textColor: ColorConstant.primaryColor)),
                ),
              ).alignment(Alignment.bottomRight),
            ],
          ),
        ),
        SizedBox(height: AppSizesConstant.md.h),
        AutoSizeText('Today Activities', style: AppFontSpecs.title.adaptive(textColor: ColorConstant.textColor, isTextBold: true)).alignment(Alignment.topLeft),
        SizedBox(height: AppSizesConstant.sm.h),
        CustomCardWidget(
          color: Colors.white,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
                    decoration: BoxDecoration(color: ColorConstant.backgroundColor, borderRadius: BorderRadius.circular(20.0)),
                    child: AutoSizeText('8:00 AM - 10:00AM', style: AppFontSpecs.small.adaptive(textColor: ColorConstant.textColor)),
                  ),
                  SizedBox(width: AppSizesConstant.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
                    decoration: BoxDecoration(color: ColorConstant.backgroundColor, borderRadius: BorderRadius.circular(20.0)),
                    child: AutoSizeText('Just now', style: AppFontSpecs.small.adaptive(textColor: ColorConstant.textColor)),
                  ),
                ],
              ),
              SizedBox(height: AppSizesConstant.sm.h),
              AutoSizeText(
                'Weekly meeting',
                style: AppFontSpecs.title.adaptive(isTextBold: true, textColor: ColorConstant.textColor),
              ).alignment(Alignment.topLeft),
              AutoSizeText(
                'Morning meeting with Vogue company',
                style: AppFontSpecs.caption.adaptive(textColor: ColorConstant.textColor),
              ).alignment(Alignment.topLeft),
              SizedBox(height: AppSizesConstant.sm.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OverlapAvatarWidget(users: users, maxVisible: 5, size: 32, overlapOffset: 15),
                  CustomInkWelWidget(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: ColorConstant.primaryColor),
                      child: AutoSizeText('Join now', style: AppFontSpecs.body.adaptive()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );

    // Container(
    //   padding: EdgeInsets.symmetric(horizontal: AppSizesConstant.cardPadding),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     children: [
    //       TextField(
    //         controller: channelController,
    //         decoration: InputDecoration(
    //           errorText: validateError ? 'Channel name is mandatory' : null,
    //           border: OutlineInputBorder(),
    //           hintText: 'Channel name',
    //         ),
    //       ),
    //       RadioListTile(
    //         title: AutoSizeText('Broadcaster'),
    //         onChanged: (ClientRoleType? value) {
    //           setState(() {
    //             role = value;
    //           });
    //         },
    //         value: ClientRoleType.clientRoleBroadcaster,
    //         groupValue: role,
    //       ),
    //       RadioListTile(
    //         title: AutoSizeText('Audience'),
    //         onChanged: (ClientRoleType? value) {
    //           setState(() {
    //             role = value;
    //           });
    //         },
    //         value: ClientRoleType.clientRoleAudience,
    //         groupValue: role,
    //       ),
    //       ElevatedButton(onPressed: onJoin, style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 40)), child: AutoSizeText('Join')),
    //     ],
    //   ),
    // ),
  }
}
