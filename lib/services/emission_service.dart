import 'package:cloud_firestore/cloud_firestore.dart';

class EmissionService {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  // Criar emissão

  Future<void> addEmission({

    required double energia,
    required String combustivel,
    required double quantidadeCombustivel,
    required double producao,
    required double residuos,

  }) async {

    await _db
        .collection("emissions")
        .add({

      "energia": energia,

      "combustivel":
      combustivel,

      "quantidadeCombustivel":
      quantidadeCombustivel,

      "producao":
      producao,

      "residuos":
      residuos,

      "createdAt":
      Timestamp.now(),

    });

  }

  // Atualizar emissão

  Future<void> updateEmission({

    required String id,
    required double energia,
    required String combustivel,
    required double quantidadeCombustivel,
    required double producao,
    required double residuos,

  }) async {

    await _db
        .collection("emissions")
        .doc(id)
        .update({

      "energia":
      energia,

      "combustivel":
      combustivel,

      "quantidadeCombustivel":
      quantidadeCombustivel,

      "producao":
      producao,

      "residuos":
      residuos,

    });

  }

  // Excluir emissão

  Future<void> deleteEmission(
      String id
      ) async {

    await _db
        .collection("emissions")
        .doc(id)
        .delete();

  }

  // Listar emissões em tempo real

  Stream<QuerySnapshot>
  getEmissions(){

    return _db
        .collection("emissions")
        .orderBy(
          "createdAt",
          descending: true,
        )
        .snapshots();

  }

}