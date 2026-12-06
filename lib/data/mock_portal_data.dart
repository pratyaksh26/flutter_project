import '../models/activity_log.dart';
import '../models/customer.dart';
import '../models/follow_up_task.dart';

abstract final class MockPortalData {
  static const String rmName = 'Rahul Sharma';
  static const String rmInitials = 'RS';
  static const String appVersion = 'Internal Use Only • v1.0.0';

  static const List<FollowUpTask> todayFollowUps = [
    FollowUpTask(
      customerName: 'Vikramaditya Deshmukh',
      taskType: 'Loan Pitch',
      dueTime: '11:30 AM',
      status: LeadStatus.hot,
    ),
    FollowUpTask(
      customerName: 'Ananya Kulkarni',
      taskType: 'KYC Review',
      dueTime: '02:15 PM',
      status: LeadStatus.pending,
    ),
    FollowUpTask(
      customerName: 'Rohan Malhotra',
      taskType: 'Portfolio Sign-off',
      dueTime: '04:45 PM',
      status: LeadStatus.verified,
    ),
  ];

  static const List<ActivityLog> _defaultActivities = [
    ActivityLog(
      title: 'Field Visit Completed',
      description: 'Discussed term deposit renewal and pre-approved top-up.',
      dateStamp: '05 Dec 2026 • 03:30 PM',
      tone: ActivityTone.success,
    ),
    ActivityLog(
      title: 'KYC Documents Collected',
      description: 'Aadhaar & updated address proof uploaded for verification.',
      dateStamp: '02 Dec 2026 • 11:15 AM',
      tone: ActivityTone.pending,
    ),
    ActivityLog(
      title: 'Initial Advisory Call',
      description: 'Customer requested comparison of Home Loan ROI slabs.',
      dateStamp: '28 Nov 2026 • 04:50 PM',
      tone: ActivityTone.alert,
    ),
  ];

  static const List<Customer> customers = [
    Customer(
      cif: '88492014',
      name: 'Vikramaditya Deshmukh',
      segment: 'HNI Wealth • Priority',
      status: LeadStatus.hot,
      location: 'Thane West',
      phone: '+91 98204 51290',
      email: 'v.deshmukh@corpwealth.in',
      panStatus: 'Verified (e-KYC)',
      currentProduct: 'Imperia Savings + Demat',
      eligibleLimit: '₹45.0 Lakhs',
      activities: _defaultActivities,
    ),
    Customer(
      cif: '88492108',
      name: 'Ananya Kulkarni',
      segment: 'Salaried Prime • Tech',
      status: LeadStatus.pending,
      location: 'Thane West',
      phone: '+91 98193 44210',
      email: 'ananya.k@techmail.in',
      panStatus: 'Pending Re-Verification',
      currentProduct: 'Salary Classic Account',
      eligibleLimit: '₹18.5 Lakhs',
      activities: _defaultActivities,
    ),
    Customer(
      cif: '88492245',
      name: 'Rohan Malhotra',
      segment: 'SME Business • Retail',
      status: LeadStatus.verified,
      location: 'Powai',
      phone: '+91 99201 77834',
      email: 'rohan@malhotratraders.in',
      panStatus: 'Verified (e-KYC)',
      currentProduct: 'BizCurrent Advantage',
      eligibleLimit: '₹60.0 Lakhs',
      activities: _defaultActivities,
    ),
    Customer(
      cif: '88492319',
      name: 'Meera Nair',
      segment: 'Affluent • Healthcare',
      status: LeadStatus.hot,
      location: 'Mulund West',
      phone: '+91 98330 61905',
      email: 'dr.meera@medcare.in',
      panStatus: 'Verified (e-KYC)',
      currentProduct: 'Priority Savings + Locker',
      eligibleLimit: '₹35.0 Lakhs',
      activities: _defaultActivities,
    ),
    Customer(
      cif: '88492477',
      name: 'Siddharth Joshi',
      segment: 'Corporate Executive',
      status: LeadStatus.verified,
      location: 'Bandra Kurla',
      phone: '+91 98211 30542',
      email: 's.joshi@finserve.in',
      panStatus: 'Verified (e-KYC)',
      currentProduct: 'Preferred Wealth + Card',
      eligibleLimit: '₹50.0 Lakhs',
      activities: _defaultActivities,
    ),
    Customer(
      cif: '88492561',
      name: 'Priya Subramanian',
      segment: 'SME Manufacturing',
      status: LeadStatus.closed,
      location: 'Vashi',
      phone: '+91 97690 88412',
      email: 'priya@subraengg.in',
      panStatus: 'Verified (e-KYC)',
      currentProduct: 'Working Capital OD',
      eligibleLimit: '₹75.0 Lakhs',
      activities: _defaultActivities,
    ),
    Customer(
      cif: '88492690',
      name: 'Arjun Patwardhan',
      segment: 'Salaried Prime • Finance',
      status: LeadStatus.hot,
      location: 'Thane West',
      phone: '+91 98672 19403',
      email: 'arjun.p@equityhub.in',
      panStatus: 'Verified (e-KYC)',
      currentProduct: 'Salary Imperia',
      eligibleLimit: '₹28.0 Lakhs',
      activities: _defaultActivities,
    ),
  ];
}
