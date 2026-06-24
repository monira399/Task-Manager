

import 'package:flutter/material.dart';
import 'package:my_task_manager/ui/screens/new_task_screen.dart';
import 'package:my_task_manager/ui/screens/progress_task_screen.dart';
import 'package:my_task_manager/ui/screens/cancelled_task_screen.dart';
import 'package:my_task_manager/ui/screens/completed_task_screen.dart';
import '../widgets/tm_appbar.dart';

class MainNavBarHolder extends StatefulWidget {
  const MainNavBarHolder({super.key});

  static const String name = '/main_nav_bar_holder';

  @override
  State<MainNavBarHolder> createState() => _MainNavBarHolderState();
}

class _MainNavBarHolderState extends State<MainNavBarHolder> {
  int _selectedIndex = 0;

  Widget _getScreen() {
    switch (_selectedIndex) {
      case 0:
        return const NewTaskScreen();
      case 1:
        return const ProgressTaskScreen();
      case 2:
        return const CancelledTaskScreen();
      case 3:
        return const CompletedTaskScreen();
      default:
        return const NewTaskScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TMAppBar(),
      body: _getScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.new_label_outlined),
            label: 'New',
          ),
          NavigationDestination(
            icon: Icon(Icons.refresh),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.close),
            label: 'Cancelled',
          ),
          NavigationDestination(
            icon: Icon(Icons.done),
            label: 'Completed',
          ),
        ],
      ),
    );
  }
}