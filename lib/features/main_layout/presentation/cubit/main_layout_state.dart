part of 'main_layout_cubit.dart';

class MainNavigationState extends Equatable {
  final int index;

  const MainNavigationState({required this.index});

  @override
  List<Object> get props => [index];

  MainNavigationState copyWith({int? index}) {
    return MainNavigationState(index: index ?? this.index);
  }
}
