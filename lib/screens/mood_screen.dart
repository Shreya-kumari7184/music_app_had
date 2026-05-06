import 'package:flutter/material.dart';
import '../widgets/mood_button.dart';
import 'song_list_screen.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black87, Colors.black],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'Mood Music',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.count(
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToSongList(BuildContext context, String mood) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SongListScreen(mood: mood),
      ),
    );
  }
}
