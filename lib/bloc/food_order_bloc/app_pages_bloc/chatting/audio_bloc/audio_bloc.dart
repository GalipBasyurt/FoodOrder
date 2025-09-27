import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:just_audio/just_audio.dart';

part 'audio_event.dart';
part 'audio_state.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  AudioBloc() : super(AudioInitial()) {
    on<PlayAudioEvent>((event, emit) async {
      try {
        await _audioPlayer.setUrl(event.url);
        _audioPlayer.play();
        emit(AudioPlaying());
      } catch (e) {
        emit(AudioError("Failed to play audio"));
      }
    });

    on<PauseAudioEvent>((event, emit) async {
      await _audioPlayer.pause();
      emit(AudioPaused());
    });

    on<ResumeAudioEvent>((event, emit) async {
      _audioPlayer.play();
      emit(AudioPlaying());
    });
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
