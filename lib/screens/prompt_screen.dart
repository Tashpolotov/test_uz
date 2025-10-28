import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_uz/bloc/generation_bloc.dart';
import 'package:test_uz/bloc/generation_event.dart';
import 'package:test_uz/router/app_router.dart';
import 'package:test_uz/widgets/prompt_input_field.dart';
import 'package:test_uz/widgets/generate_button.dart';

/// Screen for entering the generation prompt
class PromptScreen extends StatefulWidget {
  const PromptScreen({super.key});

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    
    // Restore last prompt if exists
    final bloc = context.read<GenerationBloc>();
    if (bloc.lastPrompt != null) {
      _controller.text = bloc.lastPrompt!;
      _isButtonEnabled = true;
    }
    
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _isButtonEnabled = _controller.text.trim().isNotEmpty;
    });
  }

  void _onGeneratePressed() {
    if (_controller.text.trim().isEmpty) return;

    context.read<GenerationBloc>().add(
          GenerateImageEvent(_controller.text.trim()),
        );

    context.go(AppRoutes.result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              
              // App title
              Text(
                'AI Image Generator',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 12),
              
              // Subtitle
              Text(
                'Describe your imagination and watch it come to life',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // Input field
              PromptInputField(controller: _controller),
              
              const SizedBox(height: 24),
              
              // Generate button
              GenerateButton(
                isEnabled: _isButtonEnabled,
                onPressed: _onGeneratePressed,
              ),
              
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

