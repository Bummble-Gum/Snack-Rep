import 'package:get_it/get_it.dart';
import 'package:snack_rep/logic/cubits/navigation/navigation_cubit.dart';

class DependencyInjection {
  static void init() {
    _registerApis();
    _registerDatabase();
    _registerRepositories();
    _registerCubit();
  }


  static void _registerDatabase() {
  }

  static void _registerApis() {
  }

  static void _registerRepositories() {
  }

  static void _registerCubit() {
    GetIt.I.registerSingleton<NavigationCubit>(NavigationCubit());
  }
}