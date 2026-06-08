import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'edit_emission_screen.dart';

class EmissionListScreen extends StatelessWidget {

  const EmissionListScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Emissões registradas",
        ),

      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection("emissions")
            .orderBy(
              "createdAt",
              descending: true,
            )
            .snapshots(),

        builder: (context, snapshot) {

          if(snapshot.connectionState ==
              ConnectionState.waiting){

            return const Center(
              child:
              CircularProgressIndicator(),
            );

          }

          if(!snapshot.hasData ||
              snapshot.data!.docs.isEmpty){

            return const Center(

              child: Text(
                "Nenhuma emissão registrada",
              ),

            );

          }

          var docs =
          snapshot.data!.docs;

          return ListView.builder(

            itemCount:
            docs.length,

            itemBuilder:
                (context,index){

              var data =
              docs[index];

              return Card(

                margin:
                const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),

                elevation: 3,

                child: Padding(

                  padding:
                  const EdgeInsets.all(
                      15),

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(

                        "Dados da Empresa",

                        style: TextStyle(

                          fontSize: 18,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),

                      const SizedBox(
                        height:15,
                      ),

                      Text(
                        "⚡ Energia: ${data["energia"]} kWh",
                      ),

                      Text(
                        "⛽ Combustível: ${data["combustivel"]}",
                      ),

                      Text(
                        "🛢 Quantidade: ${data["quantidadeCombustivel"]} L",
                      ),

                      Text(
                        "🏭 Produção: ${data["producao"]} un.",
                      ),

                      Text(
                        "🗑 Resíduos: ${data["residuos"]} kg",
                      ),

                      const SizedBox(
                        height:15,
                      ),

                      Row(

                        mainAxisAlignment:
                        MainAxisAlignment.end,

                        children: [

                          IconButton(

                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),

                            onPressed: () {

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder: (_) =>
                                      EditEmissionScreen(

                                        id: data.id,

                                        energia:
                                        data["energia"]
                                            .toDouble(),

                                        quantidadeCombustivel:
                                        data["quantidadeCombustivel"]
                                            .toDouble(),

                                        combustivel:
                                        data["combustivel"],

                                        producao:
                                        data["producao"]
                                            .toDouble(),

                                        residuos:
                                        data["residuos"]
                                            .toDouble(),

                                      ),

                                ),

                              );

                            },

                          ),

                          IconButton(

                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),

                            onPressed: () async {

                              await FirebaseFirestore
                                  .instance
                                  .collection(
                                  "emissions")
                                  .doc(
                                  data.id)
                                  .delete();

                            },

                          ),

                        ],

                      )

                    ],

                  ),

                ),

              );

            },

          );

        },

      ),

    );

  }

}