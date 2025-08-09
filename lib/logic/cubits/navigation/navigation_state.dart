part of 'navigation_cubit.dart';

final Logger logger = Logger(name: 'NavigationState');

enum Page {
  home,
  stats,
  meals,
  exercises,
}

class MainNavigationState extends Equatable {
  final Page? page;

  const MainNavigationState({
    this.page
  });

  @override
  List<Object?> get props => [page];

  MainNavigationState copyWith({
    Page? page,
  }) {
    return MainNavigationState(
      page: page ?? this.page,
    );
  }
}

abstract class NavigationState extends Equatable {
  final MainNavigationState mainState;

  const NavigationState(this.mainState);

  @override
  List<Object?> get props => [mainState];
}

class NavigationInitState extends NavigationState {
  const NavigationInitState(): super(const MainNavigationState());
}

class NavigationLoadingState extends NavigationState {
  final String? message;

  NavigationLoadingState(super.mainState, { this.message }) {
    if (message != null) {
      logger.logInfo(message!);
    }
  }
}

class NavigationLoadedState extends NavigationState {
  const NavigationLoadedState(super.mainState);
}

class NavigationErrorState extends NavigationState {
  final Object error;
  final StackTrace? stackTrace;

  NavigationErrorState(super.mainState, { required this.error, this.stackTrace }) {
    logger.logError(error, stackTrace);
  }
}