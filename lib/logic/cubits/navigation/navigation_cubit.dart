import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snack_rep/logic/utilities/logger.dart';

part 'navigation_state.dart';

/// [NavigationCubit] is responsible for managing main navigation-related state
/// transitions in the application.
class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(const NavigationInitState());

  Future<void> reset() async {
    try {
      emit(NavigationLoadingState(state.mainState));

      emit(NavigationLoadedState(state.mainState.copyWith(page: Page.home)));
    } catch (error, stackTrace) {
      emit(
        NavigationErrorState(
          state.mainState,
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<void> emitPage(Page page) async {
    try {
      emit(NavigationLoadingState(state.mainState));

      emit(NavigationLoadedState(state.mainState.copyWith(page: page)));
    } catch (error, stackTrace) {
      emit(
        NavigationErrorState(
          state.mainState,
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
