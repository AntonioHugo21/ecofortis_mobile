class EmissionModel {

  String id;

  double energia;

  String combustivel;

  double quantidadeCombustivel;

  double producao;

  double residuos;

  EmissionModel({

    required this.id,
    required this.energia,
    required this.combustivel,
    required this.quantidadeCombustivel,
    required this.producao,
    required this.residuos,

  });

  Map<String,dynamic> toMap(){

    return{

      "energia":energia,

      "combustivel":
      combustivel,

      "quantidadeCombustivel":
      quantidadeCombustivel,

      "producao":
      producao,

      "residuos":
      residuos,

    };

  }

}