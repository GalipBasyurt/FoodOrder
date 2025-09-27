part of 'audio_bloc.dart';

abstract class AudioState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AudioInitial extends AudioState {}

class AudioPlaying extends AudioState {}

class AudioPaused extends AudioState {}

class AudioError extends AudioState {
  final String message;
  AudioError(this.message);
}
