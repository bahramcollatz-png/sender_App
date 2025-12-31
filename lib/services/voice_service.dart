import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:flutter/foundation.dart';

class VoiceService {
  static const String _serverUrl =
      'ws://192.168.1.100:8080'; // Replace with your server IP - Use your computer's IP on the network for real devices
  WebSocketChannel? _channel;
  bool _isConnected = false;
  StreamSubscription? _subscription;

  bool get isConnected => _isConnected;

  // Callbacks for UI updates
  Function(bool)? onConnectionStatusChanged;
  Function(String)? onError;
  Function(Uint8List)? onVoiceDataReceived;

  Future<void> connect() async {
    try {
      _channel = WebSocketChannel.connect(Uri.parse(_serverUrl));

      _subscription = _channel!.stream.listen(
        (message) {
          // Handle incoming voice data
          if (message is String) {
            try {
              Uint8List audioData = base64Decode(message);
              if (onVoiceDataReceived != null) {
                onVoiceDataReceived!(audioData);
              }
            } catch (e) {
              if (onError != null) {
                onError!('Failed to decode audio data: $e');
              }
            }
          }
        },
        onError: (error) {
          _isConnected = false;
          if (onConnectionStatusChanged != null) {
            onConnectionStatusChanged!(false);
          }
          if (onError != null) {
            onError!('Connection error: $error');
          }
        },
        onDone: () {
          _isConnected = false;
          if (onConnectionStatusChanged != null) {
            onConnectionStatusChanged!(false);
          }
          if (onError != null) {
            onError!('Connection closed');
          }
        },
      );

      // Wait a bit to see if connection is successful
      await Future.delayed(const Duration(milliseconds: 500));
      _isConnected = true;
      if (onConnectionStatusChanged != null) {
        onConnectionStatusChanged!(true);
      }

      if (kDebugMode) {
        print('Voice service connected to $_serverUrl');
      }
    } catch (e) {
      _isConnected = false;
      if (onError != null) {
        onError!('Failed to connect: $e');
      }
    }
  }

  Future<void> disconnect() async {
    await _subscription?.cancel();
    await _channel?.sink.close(status.goingAway);
    _channel = null;
    _isConnected = false;
    if (onConnectionStatusChanged != null) {
      onConnectionStatusChanged!(false);
    }
  }

  void toggleConnection() {
    if (_isConnected) {
      disconnect();
    } else {
      connect();
    }
  }

  void sendCommand(String command) {
    if (_isConnected && _channel != null) {
      try {
        _channel!.sink.add(command);
      } catch (e) {
        if (onError != null) {
          onError!('Failed to send command: $e');
        }
      }
    }
  }
}
