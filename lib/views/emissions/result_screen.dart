import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {

  final double totalCO2;

  const ResultScreen({

    super.key,
    required this.totalCO2,

  });

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Resultado",
        ),
      ),

      body: Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.co2,

              size: 90,

              color: Colors.green,

            ),

            const SizedBox(
              height:30,
            ),

            const Text(

              "Emissão estimada",

              style: TextStyle(
                fontSize:22,
              ),

            ),

            const SizedBox(
              height:10,
            ),

            Text(

              "${totalCO2.toStringAsFixed(2)} kg CO₂",

              style: const TextStyle(

                fontSize:32,
                fontWeight:
                FontWeight.bold,

              ),

            ),

          ],

        ),

      ),

    );

  }

}