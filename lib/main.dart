import 'package:flutter/material.dart' hide Page;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:snack_rep/config/dependency_injection.dart';
import 'package:snack_rep/display/pages/loading/loading_page.dart';
import 'package:snack_rep/display/widgets/navigation_bars/custom_bottom_navigation_bar.dart';
import 'package:snack_rep/display/widgets/snack_bar/error_snack_bar.dart';
import 'package:snack_rep/logic/cubits/navigation/navigation_cubit.dart';

void main() {
  DependencyInjection.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnackRep',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent, brightness: Brightness.dark),
      ),
      home: Scaffold(
        bottomNavigationBar: CustomBottomNavBar(
          items: _buildNavigationItems(context)),
        body: BlocConsumer<NavigationCubit, NavigationState>(
          bloc: GetIt.I.get<NavigationCubit>(),
          listener: (context, state) {
            if (state is NavigationErrorState) {
              showErrorSnackBar(context, state.error.toString());
            }
          },
          builder: (context, state) {
            if (state is NavigationLoadedState) {
              return _buildPages(context, state);
            }

            return LoadingPage();
          },
        )
      ),
    );
  }

  List<NavigationItem> _buildNavigationItems(BuildContext context) {
    return [
          NavigationItem(
            page: Page.home,
            icon: Icon(Icons.home),
            label: "Home"
          ),
          NavigationItem(
            page: Page.stats,
            icon: Icon(Icons.auto_graph_rounded),
            label: "Stats"
          ),
          NavigationItem(
            page: Page.meals,
            icon: Icon(Icons.food_bank_outlined),
            label: "Meals"
          ),
          NavigationItem(
            page: Page.exercises,
            icon: Icon(Icons.balance_outlined),
            label: "Exercises"
          ),
        ];
  }

  Widget _buildPages(BuildContext context, NavigationLoadedState state) {
    if (state.mainState.page == Page.home) {
      return Center(child: Text("home", style: TextStyle(color: Colors.blue)));
    }

    if (state.mainState.page == Page.stats) {
      return Center(child: Text("stats", style: TextStyle(color: Colors.blue)));
    }

    if (state.mainState.page == Page.meals) {
      return Center(child: Text("meals", style: TextStyle(color: Colors.blue)));
    }

    if (state.mainState.page == Page.exercises) {
      return Center(child: Text("exercise", style: TextStyle(color: Colors.blue)));
    }

    return LoadingPage();
  }
}
