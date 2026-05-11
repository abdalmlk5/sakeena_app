import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'main_layout_state.dart';

@injectable
class MainNavigationCubit extends Cubit<MainNavigationState> {
  MainNavigationCubit() : super(const MainNavigationState(index: 0));

  void changeTab(int index) {
    if (state.index != index) {
      emit(MainNavigationState(index: index));
    }
  }
}
