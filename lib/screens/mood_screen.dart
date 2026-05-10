import 'package:flutter/material.dart';
import '../widgets/mood_button.dart';
import '../widgets/song_tile.dart';
import '../services/auth_service.dart';
import '../services/audio_service.dart';
import '../models/song_model.dart';
import 'song_list_screen.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  final AudioService _audioService = AudioService();
  int? _playingSongId;
  bool _isPlaying = false;

  @override
  void dispose() {
    _audioService.stop();
    super.dispose();
  }

  void _onTileTap(SongModel song) async {
    if (_playingSongId == song.id) {
      if (_isPlaying) {
        await _audioService.pause();
        setState(() => _isPlaying = false);
      } else {
        await _audioService.play(song.preview);
        setState(() => _isPlaying = true);
      }
    } else {
      await _audioService.play(song.preview);
      setState(() {
        _playingSongId = song.id;
        _isPlaying = true;
      });
    }
  }

  Future<void> _logout() async {
    await AuthService().signOut();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Logged out successfully')),
      );
    }
  }

  void _navigateToSongList(BuildContext context, String mood) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SongListScreen(mood: mood),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Mood Music',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign Out',
            onPressed: _logout,
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black87, Colors.black],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
                  child: Text(
                    'Select Your Mood',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.0,
                    children: [
                      MoodButton(
                        mood: 'Happy',
                        emoji: '😄',
                        startColor: Colors.yellow,
                        endColor: Colors.orange,
                        onTap: () => _navigateToSongList(context, 'Happy'),
                      ),
                      MoodButton(
                        mood: 'Sad',
                        emoji: '😢',
                        startColor: Colors.lightBlue,
                        endColor: Colors.indigo,
                        onTap: () => _navigateToSongList(context, 'Sad'),
                      ),
                      MoodButton(
                        mood: 'Focus',
                        emoji: '😌',
                        startColor: Colors.green,
                        endColor: Colors.teal,
                        onTap: () => _navigateToSongList(context, 'Focus'),
                      ),
                      MoodButton(
                        mood: 'Party',
                        emoji: '🥳',
                        startColor: Colors.pink,
                        endColor: Colors.purple,
                        onTap: () => _navigateToSongList(context, 'Party'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
