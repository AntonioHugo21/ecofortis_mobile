import 'package:cloud_firestore/cloud_firestore.dart';

class GoalsService {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  Future<void> addGoal({

    required String titulo,
    required double porcentagem,

  }) async {

    await _db
        .collection("goals")
        .add({

      "titulo": titulo,
      "porcentagem": porcentagem,
      "createdAt": Timestamp.now(),

    });

  }

  Stream<QuerySnapshot>
  getGoals(){

    return _db
        .collection("goals")
        .orderBy(
          "createdAt",
          descending: true,
        )
        .snapshots();

  }

  Future<void> deleteGoal(
      String id
      ) async {

    await _db
        .collection("goals")
        .doc(id)
        .delete();

  }

}