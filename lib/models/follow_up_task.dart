import 'customer.dart';

class FollowUpTask {
  const FollowUpTask({
    required this.customerName,
    required this.taskType,
    required this.dueTime,
    required this.status,
  });

  final String customerName;
  final String taskType;
  final String dueTime;
  final LeadStatus status;
}
