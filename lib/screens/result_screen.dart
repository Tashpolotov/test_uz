import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_uz/bloc/generation_bloc.dart';
import 'package:test_uz/bloc/generation_event.dart';
import 'package:test_uz/bloc/generation_state.dart';
import 'package:test_uz/widgets/loading_state_widget.dart';
import 'package:test_uz/widgets/success_state_widget.dart';
import 'package:test_uz/widgets/error_state_widget.dart';

/// Screen that displays the generation result
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.go('/'),
        ),
      ),
      body: BlocBuilder<GenerationBloc, GenerationState>(
        builder: (context, state) {
          if (state is GenerationLoading) {
            return LoadingStateWidget(prompt: state.prompt);
          } else if (state is GenerationSuccess) {
            return SuccessStateWidget(
              imagePath: state.imagePath,
              prompt: state.prompt,
              onTryAnother: () {
                context.read<GenerationBloc>().add(
                      const RetryGenerationEvent(),
                    );
              },
            );
          } else if (state is GenerationError) {
            return ErrorStateWidget(
              onRetry: () {
                context.read<GenerationBloc>().add(
                      const RetryGenerationEvent(),
                    );
              },
            );
          }
          
          // This shouldn't happen, but just in case
          return const Center(child: Text('No data'));
        },
      ),
    );
  }
}

