import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/data_controller.dart';
import '../controller/nav_bar_controller.dart';
import '../data/data_service.dart';
import '../models/company_model.dart';
import '../widgets/progress_chart.dart';
import '../widgets/status_widget.dart';
import 'project_details_screen.dart';

class ProjectListScreen extends StatelessWidget {
  ProjectListScreen({super.key});

  final DataController dataController = Get.find<DataController>();
  final NavigationController navController = Get.find<NavigationController>();
  final RxList<Project> filteredProjects = <Project>[].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Projects'),
        actions: [
          Obx(() => PopupMenuButton<String>(
            onSelected: (value) {
              navController.setFilter(value);
              _filterProjects(value);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'All', child: Text('All Projects')),
              const PopupMenuItem(value: 'In Progress', child: Text('In Progress')),
              const PopupMenuItem(value: 'Planning', child: Text('Planning')),
              const PopupMenuItem(value: 'Completed', child: Text('Completed')),
            ],
            icon: Row(
              children: [
                Text(navController.selectedFilter.value),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          )),
        ],
      ),
      body: Obx(() {
        if (dataController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final projects = navController.selectedFilter.value == 'All'
            ? dataController.company.value.projects
            : filteredProjects;

        if (projects.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.folder_open, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No projects found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: projects.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final project = projects[index];
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: () {
                  navController.selectProject(project);
                  Get.to(() => ProjectDetailScreen(project: project));
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              project.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          StatusBadge(status: project.status),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ProgressChart(
                        value: project.budget.spent,
                        total: project.budget.total,
                        label: 'Budget Utilization',
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Manager: ${project.manager.name}',
                              style: const TextStyle(color: Colors.black54),
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text(
                            '${DataService.formatDate(project.timeline.startDate)} - ${DataService.formatDate(project.timeline.endDate)}',
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }


  void _filterProjects(String status) {
    if (status == 'All') {
      filteredProjects.clear();
    } else {
      filteredProjects.value = dataController.company.value.projects
          .where((project) => project.status == status)
          .toList();
    }
  }
}