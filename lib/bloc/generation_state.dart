import 'package:equatable/equatable.dart';

/// Base class for all generation states
abstract class GenerationState extends Equatable {
  const GenerationState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any generation
class GenerationInitial extends GenerationState {
  const GenerationInitial();
}

/// State when image generation is in progress
class GenerationLoading extends GenerationState {
  final String prompt;

  const GenerationLoading(this.prompt);

  @override
  List<Object?> get props => [prompt];
}

/// State when image generation succeeded
class GenerationSuccess extends GenerationState {
  final String imagePath;
  final String prompt;

  const GenerationSuccess({
    required this.imagePath,
    required this.prompt,
  });

  @override
  List<Object?> get props => [imagePath, prompt];
}

/// State when image generation failed
class GenerationError extends GenerationState {
  final String message;
  final String prompt;

  const GenerationError({
    required this.message,
    required this.prompt,
  });

  @override
  List<Object?> get props => [message, prompt];
}

