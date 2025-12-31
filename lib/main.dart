import 'package:flutter/material.dart';
import 'services/voice_service.dart';
import 'services/audio_player_service.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyHomePage(),
  ));
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final VoiceService _voiceService = VoiceService();
  final AudioPlayerService _audioPlayer = AudioPlayerService();
  bool _isConnected = false;
  String _connectionStatus = 'Disconnected';
  String _receivingStatus = 'Not receiving';

  @override
  void initState() {
    super.initState();
    _initServices();
  }

  Future<void> _initServices() async {
    await _audioPlayer.init();

    _voiceService.onVoiceDataReceived = (audioData) {
      _audioPlayer.playAudio(audioData);
      setState(() {
        _receivingStatus = 'Receiving...';
      });
    };

    _voiceService.onConnectionStatusChanged = (isConnected) {
      setState(() {
        _isConnected = isConnected;
        _connectionStatus = isConnected ? 'Connected' : 'Disconnected';
      });
    };

    _voiceService.onError = (error) {
      setState(() {
        _connectionStatus = 'Error: $error';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    };

    // Attempt to connect when app starts
    await _voiceService.connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff181A1B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Vibration Sender',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '1',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    _sendVibrationCommand('1');
                  },
                ),
                SizedBox(width: 15), // Spacing between buttons
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '2',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    _sendVibrationCommand('2');
                  },
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '3',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    _sendVibrationCommand('3');
                  },
                ),
                SizedBox(width: 15), // Spacing between buttons
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF303234),
                    minimumSize: Size(100, 80),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: Text(
                    '4',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    _sendVibrationCommand('4');
                  },
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              'Status: \$_connectionStatus',
              style: TextStyle(
                color: _isConnected ? Colors.green : Colors.red,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 5),
            Text(
              _receivingStatus,
              style: TextStyle(
                color: _receivingStatus.contains('Receiving')
                    ? Colors.blue
                    : Colors.grey,
                fontSize: 14,
              ),
            ),
            SizedBox(
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }

  void _sendVibrationCommand(String buttonNumber) {
    if (_isConnected) {
      String command = 'VIBRATE:\$buttonNumber';
      _voiceService.sendCommand(command);
      print('Sent vibration command: \$command');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Not connected to receiver app')),
      );
    }
  }
}
