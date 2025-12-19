
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/data_controller.dart';
import '../controller/nav_bar_controller.dart';
import '../data/data_service.dart';
import '../models/company_model.dart';
import '../widgets/progress_chart.dart';
import '../widgets/summary_card.dart';
import 'project_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final DataController dataController = Get.find<DataController>();
  final NavigationController navController = Get.find<NavigationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
          dataController.company.value.name,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        )),
      ),
      body: Obx(() {
        if (dataController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (dataController.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error: ${dataController.error.value}',
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => dataController.loadCompanyData(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final company = dataController.company.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Quick Summary Cards
              _quickSummaryCards(company),

              const SizedBox(height: 20),

              // Budget Overview
              _budgetOverview(company),

              const SizedBox(height: 20),

              // Project Statistics
              _projectStatistics(company),

            ],
          ),
        );
      }),
    );
  }

  Widget _quickSummaryCards(Company company) {

    final allPayments = dataController.getAllPayments();
    final totalPayments = allPayments.length;
    final approvedPayments = allPayments.where((p) => p.approvalFlow.status == 'Approved').length;
    final pendingPayments = allPayments.where((p) => p.approvalFlow.status == 'Pending').length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Projects, Tasks
        Row(
          children: [
            Expanded(
              child: SummaryCard(
                icon: Icons.business_center,
                title: 'Total Projects',
                value: company.projects.length.toString(),
                color: Colors.blue,
                onTap: () => navController.changeTab(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryCard(
                icon: Icons.task,
                title: 'Total Tasks',
                value: company.totalTasks.toString(),
                color: Colors.green,
                onTap: () => navController.changeTab(2),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Payment Statistics
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Payment Status',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _paymentStatusItem('Total', totalPayments, Colors.blue, Icons.payments),
                  SizedBox(width: 15,),
                  _paymentStatusItem('Approved', approvedPayments, Colors.green, Icons.check),
                  SizedBox(width: 15,),
                  _paymentStatusItem('Pending', pendingPayments, Colors.orange, Icons.pending),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget _paymentStatusItem(String title, int count, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _budgetOverview(Company company) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Budget Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ProgressChart(
            value: company.totalSpent,
            total: company.totalBudget,
            label: 'Total Budget',
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildBudgetInfo(
                'Total Budget',
                company.totalBudget,
                company.currency,
                Colors.blue,
              ),
              const SizedBox(width: 20),
              _buildBudgetInfo(
                'Total Spent',
                company.totalSpent,
                company.currency,
                Colors.green,
              ),
              const SizedBox(width: 20),
              _buildBudgetInfo(
                'Remaining',
                company.totalBudget - company.totalSpent,
                company.currency,
                Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _projectStatistics(Company company) {
    final activeProjects = company.projects.where((p) => p.status == 'In Progress').length;
    final planningProjects = company.projects.where((p) => p.status == 'Planning').length;
    final completedProjects = company.projects.where((p) => p.status == 'Completed').length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Project Status',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _projectStatusCard('In Progress', activeProjects, Colors.blue, Icons.trending_up),
              const SizedBox(width: 12),
              _projectStatusCard('Planning', planningProjects, Colors.orange, Icons.schedule),
              const SizedBox(width: 12),
              _projectStatusCard('Completed', completedProjects, Colors.green, Icons.check_circle),
            ],
          ),
        ],
      ),
    );
  }

  Widget _projectStatusCard(String title, int count, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetInfo(String title, double amount, String currency, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            DataService.formatCurrency(amount, currency),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}