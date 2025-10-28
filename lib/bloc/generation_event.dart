import 'package:equatable/equatable.dart';

/// Base class for all generation events
abstract class GenerationEvent extends Equatable {
  const GenerationEvent();

  @override
  List<Object?> get props => [];
}

/// Event to start image generation with a prompt
class GenerateImageEvent extends GenerationEvent {
  final String prompt;

  const GenerateImageEvent(this.prompt);

  @override
  List<Object?> get props => [prompt];
}

/// Event to retry generation with the same prompt
class RetryGenerationEvent extends GenerationEvent {
  const RetryGenerationEvent();
}

/// Event to reset to initial state
class ResetGenerationEvent extends GenerationEvent {
  const ResetGenerationEvent();
}

