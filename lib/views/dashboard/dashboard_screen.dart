import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../../services/calculation_service.dart';
import '../../widgets/emission_chart.dart';

import '../auth/login_screen.dart';
import '../emissions/emission_list_screen.dart';
import '../emissions/register_data_screen.dart';
import '../profile/profile_screen.dart';

class DashboardScreen extends StatelessWidget {

  DashboardScreen({
    super.key,
  });

  final CalculationService calculation =
      CalculationService();

  final AuthService authService =
      AuthService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFDFF5E1),

      appBar: AppBar(

        backgroundColor:
        const Color(0xFFDFF5E1),

        elevation: 0,

        title: const Text(

          "EcoFortis",

          style: TextStyle(

            color:
            Color(0xFF1E293B),

            fontWeight:
            FontWeight.bold,

          ),

        ),

        actions: [

          IconButton(

            icon: const Icon(

              Icons.person,

              color:
              Color(0xFF1E293B),

            ),

            onPressed:(){

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder:(_)=>
                      ProfileScreen(),

                ),

              );

            },

          ),

          IconButton(

            icon: const Icon(

              Icons.logout,

              color:
              Color(0xFF1E293B),

            ),

            onPressed:() async {

              await authService.logout();

              Navigator.pushReplacement(

                context,

                MaterialPageRoute(

                  builder:(_)=>
                  const LoginScreen(),

                ),

              );

            },

          ),

        ],

      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore
            .instance
            .collection("emissions")
            .snapshots(),

        builder:(context,snapshot){

          double energiaTotal = 0;
          double combustivelTotal = 0;
          double producaoTotal = 0;
          double residuosTotal = 0;
          double co2Total = 0;

          int registros = 0;

          if(snapshot.hasData){

            var docs =
            snapshot.data!.docs;

            registros =
                docs.length;

            for(var doc in docs){

              double energia =
              (doc["energia"] ?? 0)
                  .toDouble();

              String combustivel =
              doc["combustivel"];

              double litros =
              (doc["quantidadeCombustivel"] ?? 0)
                  .toDouble();

              double producao =
              (doc["producao"] ?? 0)
                  .toDouble();

              double residuos =
              (doc["residuos"] ?? 0)
                  .toDouble();

              energiaTotal +=
                  energia;

              combustivelTotal +=
                  litros;

              producaoTotal +=
                  producao;

              residuosTotal +=
                  residuos;

              co2Total +=
                  calculation.totalCO2(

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

            }

          }

          return SingleChildScrollView(

            padding:
            const EdgeInsets.all(20),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children:[

                const Text(

                  "Resumo Ambiental",

                  style: TextStyle(

                    fontSize:24,

                    fontWeight:
                    FontWeight.bold,

                    color:
                    Color(0xFF1E293B),

                  ),

                ),

                const SizedBox(
                  height:20,
                ),

                Row(

                  children:[

                    Expanded(

                      child:
                      dashboardCard(

                        "CO₂ Total",

                        "${co2Total.toStringAsFixed(2)} kg",

                        const Color(
                            0xFFA7D97B),

                      ),

                    ),

                    const SizedBox(
                      width:15,
                    ),

                    Expanded(

                      child:
                      dashboardCard(

                        "Energia",

                        "${energiaTotal.toStringAsFixed(0)} kWh",

                        const Color(
                            0xFF1E293B),

                      ),

                    ),

                  ],

                ),

                const SizedBox(
                  height:20,
                ),

                Container(

                  padding:
                  const EdgeInsets.all(20),

                  decoration:
                  BoxDecoration(

                    color:
                    Colors.white,

                    borderRadius:
                    BorderRadius.circular(
                        20),

                  ),

                  child: Column(

                    children:[

                      const Text(

                        "Distribuição de emissões",

                        style: TextStyle(

                          fontSize:18,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),

                      const SizedBox(
                        height:20,
                      ),

                      EmissionChart(

                        energia:
                        energiaTotal,

                        combustivel:
                        combustivelTotal,

                        producao:
                        producaoTotal,

                        residuos:
                        residuosTotal,

                      ),

                    ],

                  ),

                ),

                const SizedBox(
                  height:20,
                ),

                dashboardCard(

                  "Registros",

                  "$registros emissões",

                  Colors.white,

                ),

                const SizedBox(
                  height:30,
                ),

                SizedBox(

                  width:
                  double.infinity,

                  child:
                  ElevatedButton(

                    onPressed:(){

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:(_)=>
                          const RegisterDataScreen(),

                        ),

                      );

                    },

                    child: const Text(
                      "Registrar emissão",
                    ),

                  ),

                ),

                const SizedBox(
                  height:10,
                ),

                SizedBox(

                  width:
                  double.infinity,

                  child:
                  ElevatedButton(

                    onPressed:(){

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:(_)=>
                          const EmissionListScreen(),

                        ),

                      );

                    },

                    child: const Text(
                      "Ver emissões",
                    ),

                  ),

                ),

              ],

            ),

          );

        },

      ),

    );

  }

}

Widget dashboardCard(

String titulo,
String valor,
Color cor){

  return Container(

    padding:
    const EdgeInsets.all(20),

    decoration:
    BoxDecoration(

      color:cor,

      borderRadius:
      BorderRadius.circular(20),

    ),

    child: Column(

      children:[

        Text(

          titulo,

          style: TextStyle(

            fontSize:16,

            color:
            cor ==
            const Color(0xFF1E293B)
                ? Colors.white
                : Colors.black,

          ),

        ),

        const SizedBox(
          height:10,
        ),

        Text(

          valor,

          style: TextStyle(

            fontSize:22,

            fontWeight:
            FontWeight.bold,

            color:
            cor ==
            const Color(0xFF1E293B)
                ? Colors.white
                : Colors.black,

          ),

        ),

      ],

    ),

  );

}