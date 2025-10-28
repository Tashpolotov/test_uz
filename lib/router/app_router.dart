import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_uz/bloc/generation_bloc.dart';
import 'package:test_uz/screens/prompt_screen.dart';
import 'package:test_uz/screens/result_screen.dart';

/// Application routes
class AppRoutes {
  static const String prompt = '/';
  static const String result = '/result';
}

/// Creates and configures the app router
GoRouter createAppRouter(GenerationBloc generationBloc) {
  return GoRouter(
    initialLocation: AppRoutes.prompt,
    routes: [
      GoRoute(
        path: AppRoutes.prompt,
        builder: (context, state) => const PromptScreen(),
      ),
      GoRoute(
        path: AppRoutes.result,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: BlocProvider.value(
              value: generationBloc,
              child: const ResultScreen(),
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          );
        },
      ),
    ],
  );
}

