import 'package:flutter/material.dart';

import '../../services/emission_service.dart';
import '../../services/calculation_service.dart';
import 'result_screen.dart';

class RegisterDataScreen extends StatefulWidget {
  const RegisterDataScreen({
    super.key,
  });

  @override
  State<RegisterDataScreen> createState() =>
      _RegisterDataScreenState();
}

class _RegisterDataScreenState
    extends State<RegisterDataScreen> {
  final energiaController =
      TextEditingController();

  final quantidadeCombustivelController =
      TextEditingController();

  final producaoController =
      TextEditingController();

  final residuosController =
      TextEditingController();

  // Dropdown combustível
  String combustivelSelecionado =
      "Diesel";

  final EmissionService
      emissionService =
      EmissionService();

  final CalculationService
      calculationService =
      CalculationService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Registrar Emissões",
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
                    "Consumo de energia",
                suffixText:
                    "kWh",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // Campo Combustível atualizado
            DropdownButtonFormField<String>(
              value:
                  combustivelSelecionado,
              decoration:
                  const InputDecoration(
                labelText:
                    "Combustível",
                border:
                    OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Diesel",
                  child:
                      Text("Diesel"),
                ),
                DropdownMenuItem(
                  value:
                      "Gasolina",
                  child: Text(
                      "Gasolina"),
                ),
                DropdownMenuItem(
                  value:
                      "Gás Natural",
                  child: Text(
                      "Gás Natural"),
                ),
                DropdownMenuItem(
                  value: "GLP",
                  child:
                      Text("GLP"),
                ),
                DropdownMenuItem(
                  value:
                      "Energia Elétrica",
                  child: Text(
                      "Energia Elétrica"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  combustivelSelecionado =
                      value!;
                });
              },
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(
              controller:
                  quantidadeCombustivelController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Quantidade de combustível",
                suffixText:
                    "L",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(
              controller:
                  producaoController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Produção mensal",
                suffixText:
                    "un.",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(
              controller:
                  residuosController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Resíduos gerados",
                suffixText:
                    "kg",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(
              width:
                  double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  try {
                    double energia =
                        double.parse(
                            energiaController
                                .text);

                    String combustivel =
                        combustivelSelecionado;

                    double litros =
                        double.parse(
                            quantidadeCombustivelController
                                .text);

                    double producao =
                        double.parse(
                            producaoController
                                .text);

                    double residuos =
                        double.parse(
                            residuosController
                                .text);

                    // Salva no Firestore
                    await emissionService
                        .addEmission(
                      energia:
                          energia,
                      combustivel:
                          combustivel,
                      quantidadeCombustivel:
                          litros,
                      producao:
                          producao,
                      residuos:
                          residuos,
                    );

                    // Calcula CO2
                    double resultado =
                        calculationService
                            .totalCO2(
                      energia:
                          energia,
                      litros:
                          litros,
                      combustivel:
                          combustivel,
                      producao:
                          producao,
                      residuos:
                          residuos,
                    );

                    // Navega
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ResultScreen(
                          totalCO2:
                              resultado,
                        ),
                      ),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Preencha os campos corretamente",
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Calcular Emissões",
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}