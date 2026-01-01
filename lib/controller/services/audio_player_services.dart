import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:just_audio/just_audio.dart';

enum PlaybackState { playing, paused, stopped, completed }
class AudioPlayerNotifier extends StateNotifier<PlaybackStatus> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isLooping = false;
  String? _lastPlayedUrl;

  AudioPlayerNotifier(AudioPlayer audioPlayer)
      : super(PlaybackStatus(state: PlaybackState.stopped)) {
    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        state = state.copyWith(totalDuration: duration);
      }
    });

    _audioPlayer.positionStream.listen((position) {
      state = state.copyWith(currentPosition: position);
    });

    _audioPlayer.playerStateStream.listen((playerState) {
      switch (playerState.processingState) {
        case ProcessingState.completed:
          _handleCompletion();
          break;
        case ProcessingState.ready:
          if (playerState.playing) {
            state = state.copyWith(state: PlaybackState.playing);
          } else {
            state = state.copyWith(state: PlaybackState.paused);
          }
          break;
        default:
          break;
      }
    });
  }


  Future<void> playAudio(String url) async {
    if (_lastPlayedUrl != url ||
        state.state == PlaybackState.stopped ||
        state.state == PlaybackState.completed) {
      await _audioPlayer.setUrl(url);
      _lastPlayedUrl = url;
      state = state.copyWith(currentUrl: url); // ✅ track current url
    }

    if (state.state != PlaybackState.playing) {
      await _audioPlayer.play();
      state = state.copyWith(state: PlaybackState.playing, currentUrl: url);
    }
  }

  Future<void> playAudioFile(String path) async {
    if (_lastPlayedUrl != path ||
        state.state == PlaybackState.stopped ||
        state.state == PlaybackState.completed) {
      await _audioPlayer.setFilePath(path);
      _lastPlayedUrl = path;
      state = state.copyWith(currentUrl: path); // ✅ track current file
    }

    if (state.state != PlaybackState.playing) {
      await _audioPlayer.play();
      state = state.copyWith(state: PlaybackState.playing, currentUrl: path);
    }
  }


  Future<void> pauseAudio() async {
    if (state.state == PlaybackState.playing) {
      await _audioPlayer.pause();
      state = state.copyWith(state: PlaybackState.paused);
    }
  }

  Future<void> stopAudio() async {
    await _audioPlayer.stop();
    state = state.copyWith(
      state: PlaybackState.stopped,
      currentPosition: Duration.zero,
    );
  }

  Future<void> seekTo(Duration position) async {
    await _audioPlayer.seek(position);
  }

  void _handleCompletion() {
    if (isLooping && _lastPlayedUrl != null) {
      _audioPlayer.seek(Duration.zero);
      _audioPlayer.play();
    } else {
      _resetAudioPlayer();
    }
  }

  void _resetAudioPlayer() {
    _audioPlayer.seek(Duration.zero);
    _audioPlayer.pause();
    state = state.copyWith(
      // currentPosition: Duration.zero,
      // totalDuration: Duration.zero,
      state: PlaybackState.paused,
    );
  }

  void toggleLooping() {
    isLooping = !isLooping;
    _audioPlayer.setLoopMode(isLooping ? LoopMode.one : LoopMode.off);
  }

  Future<void> rewind() async {
    final currentPosition = state.currentPosition;
    final newPosition = currentPosition - const Duration(seconds: 10);
    await seekTo(newPosition >= Duration.zero ? newPosition : Duration.zero);
  }

  Future<void> forward() async {
    final currentPosition = state.currentPosition;
    final maxPosition = state.totalDuration;
    final newPosition = currentPosition + const Duration(seconds: 10);
    await seekTo(newPosition <= maxPosition ? newPosition : maxPosition);
  }
}
class PlaybackStatus {
  final PlaybackState state;
  final Duration currentPosition;
  final Duration totalDuration;
  final String? currentUrl; // NEW


  PlaybackStatus({
    this.state = PlaybackState.stopped,
    this.currentPosition = Duration.zero,
    this.totalDuration = Duration.zero,
    this.currentUrl
  });

  PlaybackStatus copyWith({
    PlaybackState? state,
    Duration? currentPosition,
    Duration? totalDuration,
    String? currentUrl,
  }) {
    return PlaybackStatus(
      state: state ?? this.state,
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
      currentUrl: currentUrl ?? this.currentUrl,
    );
  }

}
