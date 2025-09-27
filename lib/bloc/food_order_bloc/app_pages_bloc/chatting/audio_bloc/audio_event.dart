part of 'audio_bloc.dart';

abstract class AudioEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PlayAudioEvent extends AudioEvent {
  final String url;
  PlayAudioEvent(this.url);
}

class PauseAudioEvent extends AudioEvent {}

class ResumeAudioEvent extends AudioEvent {}
