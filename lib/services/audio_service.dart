import 'package:audioplayers/audioplayers.dart';

/// A singleton service to manage audio playback across the app.
class AudioService {
  // Private constructor to prevent direct instantiation
  AudioService._privateConstructor();

  // The single instance of AudioService
  static final AudioService _instance = AudioService._privateConstructor();

  // Factory constructor to return the single instance
  factory AudioService() {
    return _instance;
  }

  // The core AudioPlayer instance used for all playback
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Tracks the currently playing (or paused) URL
  String? currentUrl;

  /// Plays a track from a given [url].
  /// Stops any currently playing song before starting the new one to ensure
  /// only one song plays at a time.
  Future<void> play(String url) async {
    // Stop any existing playback before buffering a new one
    await stop();
    
    // Assign the new URL
    currentUrl = url;
    
    // Play the audio source
    await _audioPlayer.play(UrlSource(url));
  }

  /// Pauses the current audio playback.
  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  /// Stops playback completely and clears the tracked [currentUrl].
  Future<void> stop() async {
    await _audioPlayer.stop();
    currentUrl = null;
  }
}
