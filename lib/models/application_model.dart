import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationModel {
  final String id;
  final String opportunityId;
  final String studentId;
  final String studentName;
  final String studentEmail;
  final String opportunityTitle;
  final String startupName;
  final String status;
  final String? coverLetter;
  final DateTime appliedAt;

  ApplicationModel({
    required this.id,
    required this.opportunityId,
    required this.studentId,
    required this.studentName,
    required this.studentEmail,
    required this.opportunityTitle,
    required this.startupName,
    required this.status,
    this.coverLetter,
    required this.appliedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'opportunityId': opportunityId,
      'studentId': studentId,
      'studentName': studentName,
      'studentEmail': studentEmail,
      'opportunityTitle': opportunityTitle,
      'startupName': startupName,
      'status': status,
      'coverLetter': coverLetter,
      'appliedAt': Timestamp.fromDate(appliedAt),
    };
  }

  factory ApplicationModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    final appliedAtValue = data['appliedAt'];

    DateTime appliedAt;

    if (appliedAtValue is Timestamp) {
      appliedAt = appliedAtValue.toDate();
    } else if (appliedAtValue is DateTime) {
      appliedAt = appliedAtValue;
    } else {
      appliedAt = DateTime.now();
    }

    return ApplicationModel(
      id: doc.id,
      opportunityId: data['opportunityId'] ?? '',
      studentId: data['studentId'] ?? '',
      studentName: data['studentName'] ?? '',
      studentEmail: data['studentEmail'] ?? '',
      opportunityTitle: data['opportunityTitle'] ?? '',
      startupName: data['startupName'] ?? '',
      status: data['status'] ?? 'pending',
      coverLetter: data['coverLetter'],
      appliedAt: appliedAt,
    );
  }
}