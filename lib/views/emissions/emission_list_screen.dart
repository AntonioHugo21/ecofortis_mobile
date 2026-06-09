import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/emission_service.dart';
import 'edit_emission_screen.dart';

class EmissionListScreen extends StatelessWidget {

  const EmissionListScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Emissões",
        ),

      ),

      body: StreamBuilder<QuerySnapshot>(

        stream:
        FirebaseFirestore.instance
            .collection("emissions")
            .where(
              "userId",
              isEqualTo: user!.uid,
            )
            .snapshots(),

        builder: (context,snapshot){

          if(snapshot.connectionState
              ==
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

                "Nenhuma emissão cadastrada",

                style: TextStyle(
                  fontSize:18,
                ),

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
                  horizontal:15,
                  vertical:8,
                ),

                child: ListTile(

                  title: Text(

                    "Energia: ${data["energia"]} kWh",

                  ),

                  subtitle: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children:[

                      Text(
                        "Combustível: ${data["combustivel"]}",
                      ),

                      Text(
                        "Produção: ${data["producao"]}",
                      ),

                      Text(
                        "Resíduos: ${data["residuos"]}",
                      ),

                    ],

                  ),

                  trailing: Row(

                    mainAxisSize:
                    MainAxisSize.min,

                    children:[

                      IconButton(

                        icon: const Icon(
                          Icons.edit,
                        ),

                        onPressed:(){

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder:(_)=>

                              EditEmissionScreen(
                                documentId:
                                data.id,
                              ),

                            ),

                          );

                        },

                      ),

                      IconButton(

                        icon: const Icon(
                          Icons.delete,
                        ),

                        onPressed:(){

                          EmissionService()
                              .deleteEmission(
                              data.id);

                        },

                      ),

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