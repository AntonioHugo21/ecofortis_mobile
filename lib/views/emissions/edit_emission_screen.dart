import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EditEmissionScreen extends StatefulWidget {

  final String documentId;

  const EditEmissionScreen({

    super.key,
    required this.documentId,

  });

  @override
  State<EditEmissionScreen> createState() =>
      _EditEmissionScreenState();

}

class _EditEmissionScreenState
    extends State<EditEmissionScreen>{

  final energiaController =
      TextEditingController();

  final producaoController =
      TextEditingController();

  final residuosController =
      TextEditingController();

  final combustivelController =
      TextEditingController();

  final litrosController =
      TextEditingController();

  @override
  void initState(){

    super.initState();

    carregarDados();

  }

  Future<void> carregarDados() async {

    var doc =
    await FirebaseFirestore.instance
        .collection("emissions")
        .doc(widget.documentId)
        .get();

    var data = doc.data();

    energiaController.text =
        data?["energia"].toString() ?? "";

    combustivelController.text =
        data?["combustivel"] ?? "";

    litrosController.text =
        data?["quantidadeCombustivel"]
            .toString() ?? "";

    producaoController.text =
        data?["producao"]
            .toString() ?? "";

    residuosController.text =
        data?["residuos"]
            .toString() ?? "";

    setState(() {});

  }

  Future<void> salvar() async {

    await FirebaseFirestore.instance
        .collection("emissions")
        .doc(widget.documentId)
        .update({

      "energia":
      double.parse(
          energiaController.text),

      "combustivel":
      combustivelController.text,

      "quantidadeCombustivel":
      double.parse(
          litrosController.text),

      "producao":
      double.parse(
          producaoController.text),

      "residuos":
      double.parse(
          residuosController.text),

    });

    Navigator.pop(context);

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
            "Editar emissão"),

      ),

      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children:[

            TextField(

              controller:
              energiaController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Energia",

              ),

            ),

            const SizedBox(
              height:15,
            ),

            TextField(

              controller:
              combustivelController,

              decoration:
              const InputDecoration(

                labelText:
                "Combustível",

              ),

            ),

            const SizedBox(
              height:15,
            ),

            TextField(

              controller:
              litrosController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Quantidade combustível",

              ),

            ),

            const SizedBox(
              height:15,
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

              ),

            ),

            const SizedBox(
              height:15,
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

              ),

            ),

            const SizedBox(
              height:25,
            ),

            SizedBox(

              width:
              double.infinity,

              child:
              ElevatedButton(

                onPressed:
                salvar,

                child:
                const Text(
                    "Salvar"),

              ),

            ),

          ],

        ),

      ),

    );

  }

}