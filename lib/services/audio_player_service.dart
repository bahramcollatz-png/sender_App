import 'dart:typed_data';
import 'package:audioplayers/audioplayers.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AudioPlayerService {
  AudioPlayer? _player;
  String? _tempPath;
  Function(String)? onError;

  Future<void> init() async {
    _player = AudioPlayer();
  }

  Future<void> playAudio(Uint8List audioData) async {
    try {
      // Save audio data to a temporary file
      Directory tempDir = await getTemporaryDirectory();
      _tempPath = '${tempDir.path}/received_audio.aac';

      File audioFile = File(_tempPath!);
      await audioFile.writeAsBytes(audioData);

      // Play the audio file
      if (_player != null) {
        await _player!.stop(); // Stop any currently playing audio
        await _player!.play(DeviceFileSource(_tempPath!));
      }
    } catch (e) {
      if (onError != null) {
        onError!('Failed to play audio: $e');
      }
    }
  }

  Future<void> stopPlayback() async {
    try {
      if (_player != null) {
        await _player!.stop();
      }
    } catch (e) {
      if (onError != null) {
        onError!('Failed to stop playback: $e');
      }
    }
  }

  Future<void> dispose() async {
    await stopPlayback();
    await _player?.dispose();
    _player = null;

    // Delete temporary file if it exists
    if (_tempPath != null) {
      File tempFile = File(_tempPath!);
      if (await tempFile.exists()) {
        await tempFile.delete();
      }
    }
  }
}
