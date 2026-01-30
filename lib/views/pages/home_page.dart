import 'dart:developer';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:push_notification/views/pages/call_page.dart';

// 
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

  @override
  void dispose() {
    channelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AutoSizeText('Home Page'), backgroundColor: Theme.of(context).colorScheme.inversePrimary),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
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
