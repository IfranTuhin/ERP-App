
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/company_model.dart';

class DataController extends GetxController {
  Rx<Company> company = Company(
    companyId: '',
    name: '',
    currency: '',
    projects: [],
  ).obs;

  RxBool isLoading = true.obs;
  RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadCompanyData();
  }

  Future<void> loadCompanyData() async {
    try {
      isLoading.value = true;
      error.value = '';

      final String jsonString = await rootBundle.loadString('assets/data.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      company.value = Company.fromJson(jsonData['company']);
      isLoading.value = false;
    } catch (e) {
      error.value = e.toString();
      // Fallback data
      company.value = Company(
        companyId: 'CMP-001',
        name: 'ABC Construction Ltd',
        currency: 'BDT',
        projects: [],
      );
      isLoading.value = false;
    }
  }

  List<Task> getAllTasks() {
    return company.value.projects.expand((project) => project.tasks).toList();
  }

  List<Payment> getAllPayments() {
    return company.value.projects.expand((project) => project.payments).toList();
  }

  Map<String, List<Task>> groupTasksByStatus() {
    final tasks = getAllTasks();
    final Map<String, List<Task>> grouped = {
      'To Do': [],
      'In Progress': [],
      'Completed': [],
    };

    for (var task in tasks) {
      grouped[task.status]?.add(task);
    }

    return grouped;
  }

}