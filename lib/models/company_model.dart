
class Company {
  final String companyId;
  final String name;
  final String currency;
  final List<Project> projects;

  Company({
    required this.companyId,
    required this.name,
    required this.currency,
    required this.projects,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      companyId: json['companyId'] ?? '',
      name: json['name'] ?? '',
      currency: json['currency'] ?? '',
      projects: (json['projects'] as List<dynamic>?)
          ?.map((e) => Project.fromJson(e))
          .toList() ??
          [],
    );
  }

  double get totalBudget {
    return projects.fold(0, (sum, project) => sum + project.budget.total);
  }

  double get totalSpent {
    return projects.fold(0, (sum, project) => sum + project.budget.spent);
  }

  int get totalTasks {
    return projects.fold(0, (sum, project) => sum + project.tasks.length);
  }

  int get pendingApprovals {
    return projects.fold(0, (sum, project) {
      return sum +
          project.payments
              .where((payment) => payment.approvalFlow.status != 'Approved')
              .length;
    });
  }
}

class Project {
  final String projectId;
  final String name;
  final String status;
  final Timeline timeline;
  final Manager manager;
  final List<Team> teams;
  final Budget budget;
  final List<Task> tasks;
  final List<Payment> payments;

  Project({
    required this.projectId,
    required this.name,
    required this.status,
    required this.timeline,
    required this.manager,
    required this.teams,
    required this.budget,
    required this.tasks,
    required this.payments,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      projectId: json['projectId'] ?? '',
      name: json['name'] ?? '',
      status: json['status'] ?? '',
      timeline: Timeline.fromJson(json['timeline'] ?? {}),
      manager: Manager.fromJson(json['manager'] ?? {}),
      teams: (json['teams'] as List<dynamic>?)
          ?.map((e) => Team.fromJson(e))
          .toList() ??
          [],
      budget: Budget.fromJson(json['budget'] ?? {}),
      tasks: (json['tasks'] as List<dynamic>?)
          ?.map((e) => Task.fromJson(e))
          .toList() ??
          [],
      payments: (json['payments'] as List<dynamic>?)
          ?.map((e) => Payment.fromJson(e))
          .toList() ??
          [],
    );
  }

  double get budgetUtilization {
    return budget.total > 0 ? (budget.spent / budget.total) * 100 : 0;
  }
}

class Timeline {
  final String startDate;
  final String endDate;

  Timeline({
    required this.startDate,
    required this.endDate,
  });

  factory Timeline.fromJson(Map<String, dynamic> json) {
    return Timeline(
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
    );
  }
}

class Manager {
  final String employeeId;
  final String name;
  final String designation;
  final String email;

  Manager({
    required this.employeeId,
    required this.name,
    required this.designation,
    required this.email,
  });

  factory Manager.fromJson(Map<String, dynamic> json) {
    return Manager(
      employeeId: json['employeeId'] ?? '',
      name: json['name'] ?? '',
      designation: json['designation'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

class Team {
  final String teamId;
  final String name;
  final List<Member> members;

  Team({
    required this.teamId,
    required this.name,
    required this.members,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      teamId: json['teamId'] ?? '',
      name: json['name'] ?? '',
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => Member.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class Member {
  final String name;
  final String role;

  Member({
    required this.name,
    required this.role,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      name: json['name'] ?? '',
      role: json['role'] ?? '',
    );
  }
}

class Budget {
  final double total;
  final double spent;
  final List<BudgetCategory> categories;

  Budget({
    required this.total,
    required this.spent,
    required this.categories,
  });

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      total: (json['total'] as num?)?.toDouble() ?? 0,
      spent: (json['spent'] as num?)?.toDouble() ?? 0,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => BudgetCategory.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class BudgetCategory {
  final String name;
  final double allocated;
  final double spent;

  BudgetCategory({
    required this.name,
    required this.allocated,
    required this.spent,
  });

  factory BudgetCategory.fromJson(Map<String, dynamic> json) {
    return BudgetCategory(
      name: json['name'] ?? '',
      allocated: (json['allocated'] as num?)?.toDouble() ?? 0,
      spent: (json['spent'] as num?)?.toDouble() ?? 0,
    );
  }

  double get utilizationPercent {
    return allocated > 0 ? (spent / allocated) * 100 : 0;
  }
}

class Task {
  final String taskId;
  final String title;
  final String assignedTeam;
  final String priority;
  final int progress;

  Task({
    required this.taskId,
    required this.title,
    required this.assignedTeam,
    required this.priority,
    required this.progress,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      taskId: json['taskId'] ?? '',
      title: json['title'] ?? '',
      assignedTeam: json['assignedTeam'] ?? '',
      priority: json['priority'] ?? '',
      progress: (json['progress'] as num?)?.toInt() ?? 0,
    );
  }

  String get status {
    if (progress == 0) return 'To Do';
    if (progress < 100) return 'In Progress';
    return 'Completed';
  }
}

class Payment {
  final String paymentId;
  final double amount;
  final String requestedBy;
  final String requestDate;
  final ApprovalFlow approvalFlow;

  Payment({
    required this.paymentId,
    required this.amount,
    required this.requestedBy,
    required this.requestDate,
    required this.approvalFlow,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      paymentId: json['paymentId'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      requestedBy: json['requestedBy'] ?? '',
      requestDate: json['requestDate'] ?? '',
      approvalFlow: ApprovalFlow.fromJson(json['approvalFlow'] ?? {}),
    );
  }
}

class ApprovalFlow {
  final String approvedBy;
  final String approvedDate;
  final String status;

  ApprovalFlow({
    required this.approvedBy,
    required this.approvedDate,
    required this.status,
  });

  factory ApprovalFlow.fromJson(Map<String, dynamic> json) {
    return ApprovalFlow(
      approvedBy: json['approvedBy'] ?? '',
      approvedDate: json['approvedDate'] ?? '',
      status: json['status'] ?? '',
    );
  }
}