import '../models/application_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class ApplicationRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('applications');

  Future<void> apply(
    ApplicationModel application,
  ) async {
    final existing = await _collection
        .where(
          'studentId',
          isEqualTo: application.studentId,
        )
        .where(
          'opportunityId',
          isEqualTo: application.opportunityId,
        )
        .limit(1)
        .get();

    if (existing.docs.isNotEmpty) {
      throw Exception('already-applied');
    }

    await _collection.add(application.toMap());
  }

  Stream<List<ApplicationModel>> getStudentApplications(
    String studentId,
  ) {
    return _collection
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(ApplicationModel.fromDocument)
              .toList(),
        );
  }

  Stream<List<ApplicationModel>> getStartupApplications(
    String startupId,
  ) {
    return _collection
        .where('startupId', isEqualTo: startupId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(ApplicationModel.fromDocument)
              .toList(),
        );
  }

  Future<void> updateStatus(
    String applicationId,
    String status,
  ) async {
    await _collection.doc(applicationId).update({
      'status': status,
    });
  }
}