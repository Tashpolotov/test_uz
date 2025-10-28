import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_uz/bloc/generation_event.dart';
import 'package:test_uz/bloc/generation_state.dart';
import 'package:test_uz/services/mock_api_service.dart';

/// BLoC that manages image generation state
class GenerationBloc extends Bloc<GenerationEvent, GenerationState> {
  final MockApiService _apiService;
  String? _lastPrompt;

  GenerationBloc(this._apiService) : super(const GenerationInitial()) {
    on<GenerateImageEvent>(_onGenerateImage);
    on<RetryGenerationEvent>(_onRetryGeneration);
    on<ResetGenerationEvent>(_onResetGeneration);
  }

  /// Handles image generation event
  Future<void> _onGenerateImage(
    GenerateImageEvent event,
    Emitter<GenerationState> emit,
  ) async {
    _lastPrompt = event.prompt;
    emit(GenerationLoading(event.prompt));

    try {
      final imageFilename = await _apiService.generate(event.prompt);
      final imagePath = 'assets/images/$imageFilename';
      emit(GenerationSuccess(imagePath: imagePath, prompt: event.prompt));
    } catch (e) {
      emit(GenerationError(
        message: e.toString(),
        prompt: event.prompt,
      ));
    }
  }

  /// Handles retry event - generates with the last prompt
  Future<void> _onRetryGeneration(
    RetryGenerationEvent event,
    Emitter<GenerationState> emit,
  ) async {
    if (_lastPrompt != null) {
      add(GenerateImageEvent(_lastPrompt!));
    }
  }

  /// Handles reset event - returns to initial state
  void _onResetGeneration(
    ResetGenerationEvent event,
    Emitter<GenerationState> emit,
  ) {
    emit(const GenerationInitial());
  }

  /// Get the last used prompt
  String? get lastPrompt => _lastPrompt;
}

