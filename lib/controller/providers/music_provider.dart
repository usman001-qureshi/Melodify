import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:melodify/model/track_model.dart';

import '../services/jamendo_services.dart';

final randomMusicProvider = FutureProvider<List<Track>>((ref) {
  final musicServices = ref.read(jamendoServicesProvider);
  return musicServices.getRandomTracks(limit: 20);
});

final popularMusicProvider = FutureProvider<List<Track>>((ref) {
  final musicServices = ref.read(jamendoServicesProvider);
  return musicServices.getPopularTracks(limit: 15);
});
final searchProvider = FutureProvider.family<List<Track>,String>((ref,query) {
  final musicServices = ref.read(jamendoServicesProvider);
  return musicServices.searchTracks(query,limit: 50);
});
