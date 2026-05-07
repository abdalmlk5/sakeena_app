part of 'onboarding_cubit.dart';

class OnboardingState extends Equatable {
  final int currentPage;
  final int locationChoice;
  final bool notifAdhan;
  final bool notifPreAdhan;
  final bool notifIqama;
  final ThemeMode selectedTheme;

  const OnboardingState({
    required this.currentPage,
    required this.locationChoice,
    required this.notifAdhan,
    required this.notifPreAdhan,
    required this.notifIqama,
    required this.selectedTheme,
  });

  factory OnboardingState.initial() {
    return const OnboardingState(
      currentPage: 0,
      locationChoice: 0,
      notifAdhan: true,
      notifPreAdhan: true,
      notifIqama: true,
      selectedTheme: ThemeMode.dark,
    );
  }

  OnboardingState copyWith({
    int? currentPage,
    int? locationChoice,
    bool? notifAdhan,
    bool? notifPreAdhan,
    bool? notifIqama,
    ThemeMode? selectedTheme,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      locationChoice: locationChoice ?? this.locationChoice,
      notifAdhan: notifAdhan ?? this.notifAdhan,
      notifPreAdhan: notifPreAdhan ?? this.notifPreAdhan,
      notifIqama: notifIqama ?? this.notifIqama,
      selectedTheme: selectedTheme ?? this.selectedTheme,
    );
  }

  @override
  List<Object> get props => [
    currentPage,
    locationChoice,
    notifAdhan,
    notifPreAdhan,
    notifIqama,
    selectedTheme,
  ];
}
