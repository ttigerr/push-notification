import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';
import 'package:push_notification/constants/app_size_constant.dart';
import 'package:push_notification/constants/color_constant.dart';
import 'package:push_notification/views/pages/call_page.dart';
import 'package:push_notification/views/widgets/custom_inkwell_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class JoinMeetingWidget extends StatefulWidget {
  const JoinMeetingWidget({super.key});

  @override
  State<JoinMeetingWidget> createState() => _JoinMeetingWidgetState();
}

class _JoinMeetingWidgetState extends State<JoinMeetingWidget> {
  final channelController = TextEditingController();
  bool validateError = false;
  ClientRoleType? role = ClientRoleType.clientRoleBroadcaster;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AutoSizeText('Start a call', style: AppFontSpecs.h18.adaptive(textColor: ColorConstant.textColor, isTextBold: true)).alignment(Alignment.topLeft),
        SizedBox(height: AppSizesConstant.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AutoSizeText('Channel name', style: AppFontSpecs.body.adaptive(textColor: ColorConstant.textColor)).alignment(Alignment.topLeft),
            SizedBox(height: AppSizesConstant.xs.h),
            TextField(
              controller: channelController,
              decoration: InputDecoration(
                errorText: validateError ? 'Channel name is mandatory' : null,
                border: OutlineInputBorder(),
                hintText: 'Enter a channel name',
              ),
              style: AppFontSpecs.body.adaptive(textColor: ColorConstant.textColor),
            ),
            // RadioListTile(
            //   title: AutoSizeText('Broadcaster'),
            //   onChanged: (ClientRoleType? value) {
            //     setState(() {
            //       role = value;
            //     });
            //   },
            //   value: ClientRoleType.clientRoleBroadcaster,
            //   groupValue: role,
            // ),
            // RadioListTile(
            //   title: AutoSizeText('Audience'),
            //   onChanged: (ClientRoleType? value) {
            //     setState(() {
            //       role = value;
            //     });
            //   },
            //   value: ClientRoleType.clientRoleAudience,
            //   groupValue: role,
            // ),
            SizedBox(height: AppSizesConstant.sm.h),
            // ElevatedButton(
            //   onPressed: onJoin,
            //   style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
            //   child: AutoSizeText('Join', style: AppFontSpecs.title.adaptive()),
            // ),
            CustomInkWelWidget(
              onTap: onJoin,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: AppSizesConstant.sm.h),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: ColorConstant.primaryColor),
                child: AutoSizeText('data', style: AppFontSpecs.title.adaptive()).center(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> onJoin() async {
    setState(() {
      channelController.text.isEmpty ? validateError = true : validateError = false;
    });

    if (channelController.text.isNotEmpty) {
      await onHandleCameraAndMic(Permission.microphone);
      await onHandleCameraAndMic(Permission.camera);
      if (!mounted) return;
      await Navigator.push(context, MaterialPageRoute(builder: (_) => CallPage(channelName: channelController.text, role: role)));
    }
  }

  Future<void> onHandleCameraAndMic(Permission permission) async {
    final status = await permission.request();
    print(status.toString());
  }
}
