import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  // Salvar usuário

  Future<void> saveUser({

    required String id,
    required String nomeEmpresa,
    required String responsavel,
    required String email,
    required String setor,

  }) async {

    await _db
        .collection("users")
        .doc(id)
        .set({

      "id": id,
      "nomeEmpresa": nomeEmpresa,
      "responsavel": responsavel,
      "email": email,
      "setor": setor,

    });

  }

}