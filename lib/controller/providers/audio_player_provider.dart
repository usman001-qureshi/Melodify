import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:hooks_riverpod/legacy.dart';

import '../services/audio_player_services.dart';

final audioPlayerNotifierProvider =
    StateNotifierProvider<AudioPlayerNotifier, PlaybackStatus>(
      (ref) => AudioPlayerNotifier(AudioPlayer()),
    );
