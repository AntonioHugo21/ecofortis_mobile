class CalculationService {

  double energiaCO2(
      double energia){

    return energia * 0.084;
  }

  double combustivelCO2(

      double litros,
      String combustivel){

    double fator = 0;

    switch(
    combustivel.toLowerCase()
    ){

      case "diesel":

        fator = 2.68;

        break;

      case "gasolina":

        fator = 2.31;

        break;

      default:

        fator = 2.0;

    }

    return litros*fator;

  }

  double producaoCO2(
      double producao){

    return producao*0.5;

  }

  double residuosCO2(
      double residuos){

    return residuos*0.8;

  }

  double totalCO2({

    required double energia,
    required double litros,
    required String combustivel,
    required double producao,
    required double residuos,

  }){

    return

        energiaCO2(
            energia)

            +

            combustivelCO2(
                litros,
                combustivel)

            +

            producaoCO2(
                producao)

            +

            residuosCO2(
                residuos);

  }

}