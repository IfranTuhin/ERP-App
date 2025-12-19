
import 'package:erp_app/screen/dashboard_screen.dart';
import 'package:erp_app/screen/payment_screen.dart';
import 'package:erp_app/screen/project_list_screen.dart';
import 'package:erp_app/screen/task_team_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/nav_bar_controller.dart';
import '../theme/app_theme.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});

  final NavigationController navController = Get.find<NavigationController>();
  final List<Widget> _screens = [
    DashboardScreen(),
    ProjectListScreen(),
    TaskTeamScreen(),
    PaymentsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
        index: navController.selectedIndex.value,
        children: _screens,
      )),
      bottomNavigationBar: Obx(() => _buildBottomNavBar()),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: navController.selectedIndex.value,
      onTap: (index) => navController.changeTab(index),
      selectedItemColor: AppTheme.primaryColor,
      unselectedItemColor: Colors.grey[600],
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 11),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list_alt),
          label: 'Projects',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.task),
          label: 'Tasks',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.payment),
          label: 'Payments',
        ),
      ],
    );
  }
}