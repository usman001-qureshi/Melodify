import 'dart:convert';
import 'package:hooks_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../model/track_model.dart';
import '../helper/view_model.dart';

final String _clientId = dotenv.env["CLIENTID"]!;
final jamendoServicesProvider = ChangeNotifierProvider<JamendoServices>((ref) {
  return JamendoServices();
});

class JamendoServices extends ViewModel {
  JamendoServices();
  static const String _baseUrl = 'https://api.jamendo.com/v3.0';
   Future<List<Track>> getPopularTracks({int limit = 20}) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/tracks/?client_id=$_clientId&format=json&limit=$limit&order=popularity_total&audioformat=mp32',);
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List tracksJson = data['results'];
        print("json in popular mussic ${tracksJson}");
        return tracksJson.map((json) => Track.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load tracks: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching tracks: $e');
    }
  }

   Future<List<Track>> searchTracks(
    String query, {
    int limit = 50,
  }) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/tracks/?client_id=$_clientId&format=json&limit=$limit&search=$query&audioformat=mp32',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List tracksJson = data['results'];
        return tracksJson.map((json) => Track.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search tracks: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching tracks: $e');
    }
  }


  Future<List<Track>> getRandomTracks({int limit = 30}) async {
    final url = Uri.parse(
      '$_baseUrl/tracks/?client_id=$_clientId'
          '&format=json'
          '&limit=$limit'
          '&order=popularity_total'
          '&audioformat=mp32',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List tracksJson = data['results'];

      final tracks = tracksJson
          .map((json) => Track.fromJson(json))
          .toList();

      tracks.shuffle(); // RANDOMIZE LOCALLY
      return tracks;
    } else {
      throw Exception('Failed to load tracks');
    }
  }
  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }


}
