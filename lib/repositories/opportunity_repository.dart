import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/opportunity_model.dart';

class OpportunityRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('opportunities');

  Stream<List<OpportunityModel>> getOpportunities() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(OpportunityModel.fromDocument)
              .toList(),
        );
  }

  Stream<List<OpportunityModel>> getStartupOpportunities(
    String startupId,
  ) {
    return _collection
        .where('startupId', isEqualTo: startupId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(OpportunityModel.fromDocument)
              .toList(),
        );
  }

  Future<void> createOpportunity(
    OpportunityModel opportunity,
  ) async {
    await _collection.add(opportunity.toMap());
  }

  Future<void> deleteOpportunity(String id) async {
    await _collection.doc(id).delete();
  }
}