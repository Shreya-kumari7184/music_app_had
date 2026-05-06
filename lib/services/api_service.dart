import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/song_model.dart';

class ApiService {
  // Static cache storing lists of songs indexed by mood
  static final Map<String, List<SongModel>> _cache = {};

  static Future<List<SongModel>> fetchSongs(String mood) async {
    final searchMood = mood.trim().toLowerCase();

    // 1. Immediately return cached results if they exist for this mood
    if (_cache.containsKey(searchMood)) {
      return _cache[searchMood]!;
    }

    try {
      final url = Uri.parse('https://itunes.apple.com/search?term=$searchMood&media=music&entity=song&limit=20');
      // Added a slight timeout for realistic connection issue testing
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        if (data.containsKey('results') && data['results'] is List) {
          final List<dynamic> songsJson = data['results'];
          final songs = songsJson
              .map((json) => SongModel.fromJson(json as Map<String, dynamic>))
              .toList();
          
          // 2. Cache successful fetch results before returning
          _cache[searchMood] = songs;
          return songs;
        }
        return [];
      } else {
        // Logically map non-200s as empty list or throw depending on design, 
        // returning empty is safest if Deezer errors lightly.
        return [];
      }
    } on SocketException catch (e) {
      // Throw explicitly for no internet
      throw SocketException("No Internet Connection: $e");
    } catch (e) {
      // General error (like format exception, timeout, etc.)
      throw Exception("Failed to fetch songs. $e");
    }
  }
}
