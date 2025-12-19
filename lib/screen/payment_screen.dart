import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/data_controller.dart';
import '../controller/nav_bar_controller.dart';
import '../data/data_service.dart';
import '../models/company_model.dart';
import '../widgets/status_widget.dart';

class PaymentsScreen extends StatelessWidget {
  PaymentsScreen({super.key});

  final DataController dataController = Get.find<DataController>();
  final NavigationController navController = Get.find<NavigationController>();
  final RxList<Payment> filteredPayments = <Payment>[].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments & Approvals'),
        actions: [
          Obx(() => PopupMenuButton<String>(
            onSelected: (value) {
              navController.setFilter(value);
              _filterPayments(value);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'All', child: Text('All Payments')),
              const PopupMenuItem(value: 'Approved', child: Text('Approved')),
              const PopupMenuItem(value: 'Pending', child: Text('Pending')),
            ],
            icon: Row(
              children: [
                Text(navController.selectedFilter.value),
                const Icon(Icons.filter_list),
              ],
            ),
          )),
        ],
      ),
      body: Obx(() {
        if (dataController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final payments = navController.selectedFilter.value == 'All'
            ? dataController.getAllPayments()
            : filteredPayments;

        if (payments.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.payment_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No payment requests found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: payments.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final payment = payments[index];
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Payment ID: ${payment.paymentId}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue,
                          ),
                        ),
                        StatusBadge(status: payment.approvalFlow.status),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      DataService.formatCurrency(payment.amount, 'BDT'),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Requested By',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                payment.requestedBy,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                DataService.formatDate(payment.requestDate),
                                style: const TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Approved By',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                payment.approvalFlow.approvedBy.isNotEmpty
                                    ? payment.approvalFlow.approvedBy
                                    : 'Pending',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                payment.approvalFlow.approvedDate.isNotEmpty
                                    ? DataService.formatDate(payment.approvalFlow.approvedDate)
                                    : '-',
                                style: const TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }


  void _filterPayments(String status) {
    if (status == 'All') {
      filteredPayments.clear();
    } else {
      filteredPayments.value = dataController.getAllPayments()
          .where((payment) => payment.approvalFlow.status == status)
          .toList();
    }
  }
}