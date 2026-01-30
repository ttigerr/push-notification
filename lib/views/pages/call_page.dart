import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:push_notification/views/utils/settings.dart';
import 'package:styled_widget/styled_widget.dart';

class CallPage extends StatefulWidget {
  final String? channelName;
  final ClientRoleType? role;
  const CallPage({super.key, this.channelName, this.role});
  static const route = '/CallPage';

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  final List<int> users = [];
  final List<String> infoStrings = [];
  bool isMuted = false; // ✅ Renamed for clarity
  bool isSpeakerOn = true; // ✅ Separate variable for speaker
  bool viewPanel = false;
  late RtcEngine engine;
  bool isJoined = false;
  bool _permissionGranted = false; // ✅ Added permission tracking

  @override
  void initState() {
    super.initState();
    _initializeWithPermissions(); // ✅ Added permission check
  }

  @override
  void dispose() {
    users.clear();
    engine.leaveChannel();
    engine.release();
    super.dispose();
  }

  // ✅ Added permission handling
  Future<void> _initializeWithPermissions() async {
    final status = await Permission.microphone.request();

    if (status.isGranted) {
      setState(() {
        _permissionGranted = true;
      });
      await initialize();
      return;
    }

    if (status.isDenied) {
      _showPermissionError();
      return;
    }

    if (status.isPermanentlyDenied || status.isRestricted) {
      _showPermissionDialog(); // open settings
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            title: Text('Permission Required'),
            content: Text('Microphone access is required for voice calls. Please enable it in Settings.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(context);
                  await openAppSettings();
                },
                child: Text('Open Settings'),
              ),
            ],
          ),
    );
  }

  void _showPermissionError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Microphone permission is required for voice calls'),
        action: SnackBarAction(label: 'Settings', onPressed: () => openAppSettings()),
      ),
    );
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  Future<void> initialize() async {
    if (appId.isEmpty) {
      setState(() {
        infoStrings.add('App ID is missing, please provide your App ID in settings.dart');
        infoStrings.add('Agora Engine is not starting');
      });
      return;
    }

    try {
      engine = createAgoraRtcEngine();

      await engine.initialize(RtcEngineContext(appId: appId, channelProfile: ChannelProfileType.channelProfileCommunication));

      // ✅ Keep this - explicitly disables video rendering
      await engine.disableVideo();

      await engine.enableAudio();

      await engine.setDefaultAudioRouteToSpeakerphone(true);

      addAgoraEventHandlers();

      await engine.setAudioProfile(profile: AudioProfileType.audioProfileDefault, scenario: AudioScenarioType.audioScenarioChatroom);

      await engine.joinChannel(
        token: token,
        channelId: widget.channelName!,
        uid: 0,
        options: ChannelMediaOptions(
          channelProfile: ChannelProfileType.channelProfileCommunication,
          publishCameraTrack: false, // ✅ Keep this
          publishMicrophoneTrack: true,
          autoSubscribeAudio: true,
          autoSubscribeVideo: false, // ✅ Keep this
        ),
      );
    } catch (e) {
      debugPrint('Error initializing Agora: $e');
      setState(() {
        infoStrings.add('Error: $e');
      });
    }
  }

  void addAgoraEventHandlers() {
    engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) async {
          // debugPrint('Local user joined: ${connection.localUid}');

          // // ✅ Enable speaker after successfully joining
          await engine.setEnableSpeakerphone(true);

          setState(() {
            infoStrings.add('Local user joined: ${connection.localUid}');
            isJoined = true;
            isSpeakerOn = true; // Update state
          });
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          setState(() {
            infoStrings.add('Remote user joined: $remoteUid');
            users.add(remoteUid);
          });
        },
        onUserOffline: (RtcConnection connection, int remoteUid, UserOfflineReasonType reason) {
          setState(() {
            infoStrings.add('Remote user offline: $remoteUid');
            users.remove(remoteUid);
          });
        },
        onLeaveChannel: (RtcConnection connection, RtcStats stats) {
          setState(() {
            infoStrings.add('Leave channel');
            users.clear();
            isJoined = false;
          });
        },
        onError: (ErrorCodeType err, String msg) {
          setState(() {
            infoStrings.add('Error: $err, $msg');
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Show loading while checking permissions
    if (!_permissionGranted) {
      return Scaffold(
        backgroundColor: Colors.grey[900],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.blueAccent),
              SizedBox(height: 20),
              Text('Checking permissions...', style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      );
    }

    return Scaffold(appBar: AppBar(title: Text('Voice Call'), centerTitle: true), body: Center(child: Stack(children: [_voiceCallUI(), _panel(), _toolbar()])));
  }

  Widget _voiceCallUI() {
    final isGroupCall = users.isNotEmpty;
    return Container(color: Colors.grey[900], child: isGroupCall ? _buildGroupCallGrid() : _buildSingleCallUI());
  }

  Widget _buildSingleCallUI() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.blueAccent.withAlpha(20), border: Border.all(color: Colors.blueAccent, width: 3)),
            child: Icon(Icons.person, size: 60, color: Colors.blueAccent),
          ),
          SizedBox(height: 30),
          Text(widget.channelName ?? 'Voice Call', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text(users.isEmpty ? 'Calling...' : 'Connected', style: TextStyle(color: Colors.white70, fontSize: 16)),
          if (users.isNotEmpty)
            Padding(padding: EdgeInsets.only(top: 8), child: Text('User ${users.first}', style: TextStyle(color: Colors.white60, fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildGroupCallGrid() {
    final allParticipants = [0, ...users];

    return Column(
      children: [
        // Header
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            children: [
              Text(widget.channelName ?? 'Group Call', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('${allParticipants.length} participant(s)', style: TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),

        // Fixed Grid (non-scrollable)
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _getGridColumns(allParticipants.length),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.3,
              ),
              itemCount: allParticipants.length,
              itemBuilder: (context, index) {
                final uid = allParticipants[index];
                final isLocalUser = uid == 0;
                return _buildParticipantCard(uid, isLocalUser);
              },
            ),
          ).padding(horizontal: 16),
        ),
      ],
    );
  }

  Widget _buildParticipantCard(int uid, bool isLocalUser) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isLocalUser ? Colors.blueAccent : Colors.white24, width: 2),
      ),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(shape: BoxShape.circle, color: isLocalUser ? Colors.blueAccent.withAlpha(30) : Colors.green.withAlpha(30)),
                child: Icon(Icons.person, size: 30, color: isLocalUser ? Colors.blueAccent : Colors.green),
              ),
              SizedBox(height: 12),
              AutoSizeText(isLocalUser ? 'You' : 'User $uid', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
              SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.green)),
                  SizedBox(width: 6),
                  AutoSizeText('Active', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ],
          ),
          // ✅ Show mute indicator for local user
          if (isLocalUser && isMuted)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: Icon(Icons.mic_off, size: 16, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  int _getGridColumns(int participantCount) {
    if (participantCount <= 2) return 1;
    if (participantCount <= 4) return 2;
    if (participantCount <= 9) return 3;
    return 4;
  }

  Widget _panel() {
    return Visibility(
      visible: viewPanel,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 48),
        alignment: Alignment.bottomCenter,
        child: Container(
          height: 200,
          color: Colors.black54,
          child: ListView.builder(
            reverse: true,
            itemCount: infoStrings.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                child: Text(infoStrings[index], style: TextStyle(color: Colors.white, fontSize: 12)),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _toolbar() {
    return Container(
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.fromLTRB(0, 20, 0, 48),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ✅ Microphone button (FIXED)
          RawMaterialButton(
            onPressed: () {
              setState(() {
                isMuted = !isMuted;
              });
              engine.muteLocalAudioStream(isMuted);
            },
            shape: CircleBorder(),
            elevation: 2.0,
            fillColor: isMuted ? Colors.red : Colors.white,
            padding: EdgeInsets.all(12.0),
            child: Icon(isMuted ? Icons.mic_off : Icons.mic, color: isMuted ? Colors.white : Colors.blueAccent, size: 20.0),
          ),
          SizedBox(width: 20),

          // End call button
          RawMaterialButton(
            onPressed: () => Navigator.pop(context),
            shape: CircleBorder(),
            elevation: 2.0,
            fillColor: Colors.redAccent,
            padding: EdgeInsets.all(15.0),
            child: Icon(Icons.call_end, color: Colors.white, size: 35.0),
          ),
          SizedBox(width: 20),

          // Speakerphone button
          RawMaterialButton(
            onPressed: () {
              setState(() {
                isSpeakerOn = !isSpeakerOn;
              });
              engine.setEnableSpeakerphone(isSpeakerOn);
            },
            shape: const CircleBorder(),
            elevation: 2.0,
            fillColor: isSpeakerOn ? Colors.blueAccent : Colors.white,
            padding: const EdgeInsets.all(12.0),
            child: Icon(isSpeakerOn ? Icons.volume_up : Icons.volume_off, color: isSpeakerOn ? Colors.white : Colors.grey, size: 20.0),
          ),
        ],
      ),
    );
  }
}
