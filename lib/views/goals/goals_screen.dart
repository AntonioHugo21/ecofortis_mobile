import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../services/goals_service.dart';

class GoalsScreen extends StatefulWidget {

  const GoalsScreen({
    super.key,
  });

  @override
  State<GoalsScreen> createState() =>
      _GoalsScreenState();

}

class _GoalsScreenState
    extends State<GoalsScreen>{

  final GoalsService service =
      GoalsService();

  final tituloController =
      TextEditingController();

  final porcentagemController =
      TextEditingController();

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
            "Metas"),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children:[

            TextField(

              controller:
              tituloController,

              decoration:
              const InputDecoration(

                labelText:
                "Título da meta",

              ),

            ),

            const SizedBox(
              height:10,
            ),

            TextField(

              controller:
              porcentagemController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Porcentagem (%)",

              ),

            ),

            const SizedBox(
              height:20,
            ),

            SizedBox(

              width:
              double.infinity,

              child:
              ElevatedButton(

                onPressed:() async {

                  await service
                      .addGoal(

                    titulo:
                    tituloController.text,

                    porcentagem:
                    double.parse(
                      porcentagemController.text,
                    ),

                  );

                  tituloController.clear();

                  porcentagemController.clear();

                },

                child:
                const Text(
                  "Salvar Meta",
                ),

              ),

            ),

            const SizedBox(
              height:20,
            ),

            Expanded(

              child:
              StreamBuilder<QuerySnapshot>(

                stream:
                service.getGoals(),

                builder:
                    (context,snapshot){

                  if(!snapshot.hasData){

                    return const Center(

                      child:
                      CircularProgressIndicator(),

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

                      double valor =
                      (data[
                      "porcentagem"])
                          .toDouble();

                      return Card(

                        child:
                        ListTile(

                          title:
                          Text(
                            data[
                            "titulo"],
                          ),

                          subtitle:
                          Column(

                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children:[

                              Text(
                                  "$valor%"
                              ),

                              const SizedBox(
                                height:8,
                              ),

                              LinearProgressIndicator(

                                value:
                                valor/100,

                              )

                            ],

                          ),

                          trailing:

                          IconButton(

                            icon:
                            const Icon(
                                Icons.delete
                            ),

                            onPressed:(){

                              service
                                  .deleteGoal(
                                  data.id
                              );

                            },

                          ),

                        ),

                      );

                    },

                  );

                },

              ),

            ),

          ],

        ),

      ),

    );

  }

}