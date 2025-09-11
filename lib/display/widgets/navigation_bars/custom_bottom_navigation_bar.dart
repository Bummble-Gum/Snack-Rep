import 'package:flutter/material.dart' hide Page;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:snack_rep/logic/cubits/navigation/navigation_cubit.dart';

class NavigationItem {
  final Page page;
  final Widget icon;
  final String label;

  NavigationItem({required this.page, required this.icon, required this.label});
}

class CustomBottomNavBar extends StatefulWidget {
  final List<NavigationItem> items;

  const CustomBottomNavBar({super.key, required this.items});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  late Page? _currentPage = Page.home;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _setPage({Page? page}) async {
    if (page != null) {
      await GetIt.I.get<NavigationCubit>().emitPage(page);

      setState(() {
        _currentPage = page;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      bloc: GetIt.I.get<NavigationCubit>(),
      builder: (context, state) {
        return BottomNavigationBar(
          items: widget.items
              .map(
                (item) =>
                    BottomNavigationBarItem(icon: item.icon, label: item.label),
              )
              .toList(),
          currentIndex: _currentPage != null
              ? widget.items.indexWhere((item) => item.page == _currentPage)
              : 0,
          onTap: (index) => _setPage(page: widget.items[index].page),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,
          backgroundColor: Colors.blue,
        );
      },
    );
  }
}
