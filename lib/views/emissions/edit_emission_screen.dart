import 'package:flutter/material.dart';

import '../../services/emission_service.dart';

class EditEmissionScreen extends StatefulWidget {

  final String id;

  final double energia;
  final String combustivel;
  final double quantidadeCombustivel;
  final double producao;
  final double residuos;

  const EditEmissionScreen({

    super.key,

    required this.id,
    required this.energia,
    required this.combustivel,
    required this.quantidadeCombustivel,
    required this.producao,
    required this.residuos,

  });

  @override
  State<EditEmissionScreen>
      createState() =>
      _EditEmissionScreenState();

}

class _EditEmissionScreenState
    extends State<EditEmissionScreen> {

  final energiaController =
      TextEditingController();

  final combustivelController =
      TextEditingController();

  final quantidadeController =
      TextEditingController();

  final producaoController =
      TextEditingController();

  final residuosController =
      TextEditingController();

  final EmissionService
      emissionService =
      EmissionService();

  @override
  void initState() {

    super.initState();

    energiaController.text =
        widget.energia.toString();

    combustivelController.text =
        widget.combustivel;

    quantidadeController.text =
        widget.quantidadeCombustivel.toString();

    producaoController.text =
        widget.producao.toString();

    residuosController.text =
        widget.residuos.toString();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Editar Emissão",
        ),

      ),

      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller:
              energiaController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Energia",

                suffixText:
                "kWh",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:20,
            ),

            TextField(

              controller:
              combustivelController,

              decoration:
              const InputDecoration(

                labelText:
                "Combustível",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:20,
            ),

            TextField(

              controller:
              quantidadeController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Quantidade",

                suffixText:
                "L",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:20,
            ),

            TextField(

              controller:
              producaoController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Produção",

                suffixText:
                "un.",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:20,
            ),

            TextField(

              controller:
              residuosController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Resíduos",

                suffixText:
                "kg",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(
              height:30,
            ),

            SizedBox(

              width:
              double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  try{

                    await emissionService
                        .updateEmission(

                      id:
                      widget.id,

                      energia:
                      double.parse(
                          energiaController.text),

                      combustivel:
                      combustivelController.text,

                      quantidadeCombustivel:
                      double.parse(
                          quantidadeController.text),

                      producao:
                      double.parse(
                          producaoController.text),

                      residuos:
                      double.parse(
                          residuosController.text),

                    );

                    Navigator.pop(
                        context);

                  }

                  catch(e){

                    ScaffoldMessenger.of(
                        context)
                        .showSnackBar(

                      const SnackBar(

                        content: Text(
                          "Erro ao atualizar dados",
                        ),

                      ),

                    );

                  }

                },

                child: const Text(
                  "Salvar alterações",
                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}