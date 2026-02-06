import 'dart:developer';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';
import 'package:push_notification/constants/app_size_constant.dart';
import 'package:push_notification/constants/chips_menu_constant.dart';
import 'package:push_notification/constants/color_constant.dart';
import 'package:push_notification/views/pages/call_page.dart';
import 'package:push_notification/views/widgets/chips_widget.dart';
import 'package:push_notification/views/widgets/join_meeting_widget.dart';
import 'package:push_notification/views/widgets/new_meeting_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  static const route = '/Homepage';

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final channelController = TextEditingController();
  bool validateError = false;
  ClientRoleType? role = ClientRoleType.clientRoleBroadcaster;
  String? selectedChip;
  final chipData = ChipsMenuConstant().chipsMenu;

  @override
  void dispose() {
    channelController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (chipData.isNotEmpty) {
      selectedChip = chipData.first['name'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.backgroundColor,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AutoSizeText('Calling', style: AppFontSpecs.h18.adaptive(isTextBold: true, textColor: ColorConstant.textColor)),
            CircleAvatar(radius: 16, backgroundColor: Colors.amber, child: AutoSizeText('T', style: AppFontSpecs.h18.adaptive(isTextBold: true))),
          ],
        ).padding(horizontal: AppSizesConstant.cardPadding),
      ),
      body: Column(
        children: [
          ChipsWidget(
            chips: chipData,
            onSelected: (chipName) {
              setState(() {
                selectedChip = chipName;
              });
            },
            selectedChip: selectedChip,
          ),
          SizedBox(height: AppSizesConstant.md.h),
          if (selectedChip == 'New meeting') ...[NewMeetingWidget()] else if (selectedChip == 'Join') ...[JoinMeetingWidget()],
        ],
      ).padding(horizontal: AppSizesConstant.cardPadding),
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
    log(status.toString());
  }
}
