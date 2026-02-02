import 'dart:developer';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';
import 'package:push_notification/constants/app_size_constant.dart';
import 'package:push_notification/constants/chips_menu_constant.dart';
import 'package:push_notification/constants/color_constant.dart';
import 'package:push_notification/views/pages/call_page.dart';
import 'package:push_notification/views/widgets/chips_widget.dart';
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

  @override
  void dispose() {
    channelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chipData = ChipsMenuConstant().chipsMenu;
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
              log('Selected: $chipName');
            },
            selectedChip: selectedChip,
          ),
          AutoSizeText('Enter Channel Name', style: AppFontSpecs.body.adaptive()),
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSizesConstant.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: channelController,
                  decoration: InputDecoration(
                    errorText: validateError ? 'Channel name is mandatory' : null,
                    border: OutlineInputBorder(),
                    hintText: 'Channel name',
                  ),
                ),
                RadioListTile(
                  title: AutoSizeText('Broadcaster'),
                  onChanged: (ClientRoleType? value) {
                    setState(() {
                      role = value;
                    });
                  },
                  value: ClientRoleType.clientRoleBroadcaster,
                  groupValue: role,
                ),
                RadioListTile(
                  title: AutoSizeText('Audience'),
                  onChanged: (ClientRoleType? value) {
                    setState(() {
                      role = value;
                    });
                  },
                  value: ClientRoleType.clientRoleAudience,
                  groupValue: role,
                ),
                ElevatedButton(onPressed: onJoin, style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 40)), child: AutoSizeText('Join')),
              ],
            ),
          ),
        ],
      ),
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
