import 'activity_log.dart';

enum LeadStatus {
  hot,
  verified,
  pending,
  closed,
}

extension LeadStatusX on LeadStatus {
  String get badgeLabel {
    switch (this) {
      case LeadStatus.hot:
        return 'HOT';
      case LeadStatus.verified:
        return 'VERIFIED';
      case LeadStatus.pending:
        return 'PENDING';
      case LeadStatus.closed:
        return 'CLOSED';
    }
  }
}

class Customer {
  const Customer({
    required this.cif,
    required this.name,
    required this.segment,
    required this.status,
    required this.location,
    required this.phone,
    required this.email,
    required this.panStatus,
    required this.currentProduct,
    required this.eligibleLimit,
    required this.activities,
  });

  final String cif;
  final String name;
  final String segment;
  final LeadStatus status;
  final String location;
  final String phone;
  final String email;
  final String panStatus;
  final String currentProduct;
  final String eligibleLimit;
  final List<ActivityLog> activities;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get formattedCif => 'CIF: $cif';
}
