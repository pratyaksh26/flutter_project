enum ActivityTone {
  success,
  pending,
  alert,
}

class ActivityLog {
  const ActivityLog({
    required this.title,
    required this.description,
    required this.dateStamp,
    required this.tone,
  });

  final String title;
  final String description;
  final String dateStamp;
  final ActivityTone tone;
}
