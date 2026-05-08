import 'dart:io';
import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../services/api_service.dart';
import '../services/audio_service.dart';
import '../widgets/song_tile.dart';
import '../services/favorites_service.dart';
class SongListScreen extends StatefulWidget {
  final String mood;

  const SongListScreen({super.key, required this.mood});

  @override
  State<SongListScreen> createState() => _SongListScreenState();
}

class _SongListScreenState extends State<SongListScreen> {
  List<SongModel>? _songs;
  bool _isLoading = true;
  String? _errorMessage;

  int? _playingIndex;
  bool _isPlaying = false;

  late String _currentMood;
  final TextEditingController _searchController = TextEditingController();

  final AudioService _audioService = AudioService();
  final FavoritesService _favoritesService = FavoritesService();
  // Animation state
  double _listOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    _currentMood = widget.mood;
    _searchController.text = _currentMood;
    _fetchSongs(_currentMood);
  }

  @override
  void dispose() {
    // Correctly dispose of the audio service and the search controller
    _audioService.stop();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchSongs(String queryMood) async {
    if (queryMood.trim().isEmpty) return;

    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
        _listOpacity = 0.0; // Reset opacity for fade-in effect later
        _currentMood = queryMood;
      });
    }

    // Stop current track when fetching new ones
    await _audioService.stop();
    if (mounted) {
      setState(() {
        _isPlaying = false;
        _playingIndex = null;
      });
    }

    try {
      final songs = await ApiService.fetchSongs(queryMood);
      if (mounted) {
        setState(() {
          if (songs.isEmpty) {
            _errorMessage = "No songs found for '$_currentMood'.";
          } else {
            _songs = songs;
          }
          _isLoading = false;
        });

        // Trigger the AnimatedOpacity fade-in shortly after building the list
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted && _songs != null && _songs!.isNotEmpty) {
            setState(() {
              _listOpacity = 1.0;
            });
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        // Display an error Snackbar specifically for connectivity issues
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is SocketException 
                  ? 'No internet connection. Please try again.' 
                  : 'Failed to access Deezer API.',
            ),
            backgroundColor: Colors.redAccent,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  Color _getStartColor() {
    switch (widget.mood) {
      case 'Happy': return Colors.yellow;
      case 'Sad': return Colors.lightBlue;
      case 'Focus': return Colors.green;
      case 'Party': return Colors.pink;
      default: return Colors.deepPurple;
    }
  }

  Color _getEndColor() {
    switch (widget.mood) {
      case 'Happy': return Colors.orange;
      case 'Sad': return Colors.indigo;
      case 'Focus': return Colors.teal;
      case 'Party': return Colors.purple;
      default: return Colors.black;
    }
  }

  void _onTileTap(int index, SongModel song) async {
    if (_playingIndex == index) {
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
        _playingIndex = index;
        _isPlaying = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          widget.mood == _currentMood 
            ? '${widget.mood} Music' 
            : '$_currentMood Search',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          // Uses original mood colors so the user doesn't jump visuals instantly when searching,
          // or we can fallback to purple/black depending on logic!
          gradient: LinearGradient(
            colors: [_getStartColor(), _getEndColor()],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildSearchBar(),
              Expanded(child: _buildBody()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search for a custom mood...',
          hintStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.black26,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          prefixIcon: const Icon(Icons.search, color: Colors.white70),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear, color: Colors.white70),
            onPressed: () {
              _searchController.clear();
            },
          ),
        ),
        textInputAction: TextInputAction.search,
        onSubmitted: (value) {
          FocusScope.of(context).unfocus();
          _fetchSongs(value);
        },
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _errorMessage!,
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    if (_songs == null || _songs!.isEmpty) {
      return const Center(
        child: Text(
          "No songs found.",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      );
    }

    return AnimatedOpacity(
      opacity: _listOpacity,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeIn,
      child: ListView.builder(
        itemCount: _songs!.length,
        itemBuilder: (context, index) {
          final song = _songs![index];
          final isSongPlaying = _playingIndex == index && _isPlaying;

          return SongTile(
  song: song,
  isPlaying: isSongPlaying,
  onTap: () => _onTileTap(index, song),
  onFavoriteTap: () async {
    try {
      await _favoritesService.addFavorite(
        songName: song.title,
        artistName: song.artist,
        imageUrl: song.cover,
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Added to favorites'),
          ),
        );
      }
    } catch (e) {
      if (context.mounted)  {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save favorite: $e'),
          ),
        );
      }
    }
  },
);
        },
      ),
    );
  }
}
