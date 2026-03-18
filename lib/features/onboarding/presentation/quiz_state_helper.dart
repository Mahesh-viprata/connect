import 'package:equatable/equatable.dart';

abstract class QuizEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class NextStepRequested extends QuizEvent {}

class PreviousStepRequested extends QuizEvent {}

class InterestToggled extends QuizEvent {
  final String interest;
  InterestToggled(this.interest);
  @override
  List<Object?> get props => [interest];
}

class GenreToggled extends QuizEvent {
  final String genre;
  GenreToggled(this.genre);
  @override
  List<Object?> get props => [genre];
}

class QuizSubmitted extends QuizEvent {}

class QuizState extends Equatable {
  final int currentStep;
  final List<String> selectedInterests;
  final List<String> selectedGenres;
  final bool isSubmitting;

  const QuizState({
    this.currentStep = 1,
    this.selectedInterests = const [],
    this.selectedGenres = const [],
    this.isSubmitting = false,
  });

  QuizState copyWith({
    int? currentStep,
    List<String>? selectedInterests,
    List<String>? selectedGenres,
    bool? isSubmitting,
  }) {
    return QuizState(
      currentStep: currentStep ?? this.currentStep,
      selectedInterests: selectedInterests ?? this.selectedInterests,
      selectedGenres: selectedGenres ?? this.selectedGenres,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  List<Object?> get props => [
    currentStep,
    selectedInterests,
    selectedGenres,
    isSubmitting,
  ];
}

class QuizBloc {
  // Simple Mock BLoC for UI development without actual implementation yet
  // Once we have a real BLoC pattern, this will be replaced.
}
