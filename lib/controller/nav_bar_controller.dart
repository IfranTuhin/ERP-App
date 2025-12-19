//
//
// import 'package:get/get.dart';
//
// import '../models/company_model.dart';
//
// class NavigationController extends GetxController {
//   final RxInt selectedIndex = 0.obs;
//   final Rxn<Project> selectedProject = Rxn<Project>();
//
//   void changeTab(int index) {
//     selectedIndex.value = index;
//   }
//
// }

import 'package:get/get.dart';
import '../models/company_model.dart';

class NavigationController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final Rxn<Project> selectedProject = Rxn<Project>();
  final RxString selectedFilter = 'All'.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  void selectProject(Project project) {
    selectedProject.value = project;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }
}