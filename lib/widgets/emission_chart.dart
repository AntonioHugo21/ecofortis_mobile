import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class EmissionChart extends StatelessWidget {

  final double energia;
  final double combustivel;
  final double producao;
  final double residuos;

  const EmissionChart({

    super.key,

    required this.energia,
    required this.combustivel,
    required this.producao,
    required this.residuos,

  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 250,

      child: PieChart(

        PieChartData(

          centerSpaceRadius: 60,

          sectionsSpace: 3,

          sections: [

            PieChartSectionData(

              value: energia,

              color:
              const Color(
                  0xFFA7D97B),

              title:
              "Energia",

              radius: 40,

            ),

            PieChartSectionData(

              value: combustivel,

              color:
              Colors.blue,

              title:
              "Comb.",

              radius:40,

            ),

            PieChartSectionData(

              value: producao,

              color:
              Colors.orange,

              title:
              "Prod.",

              radius:40,

            ),

            PieChartSectionData(

              value: residuos,

              color:
              Colors.grey,

              title:
              "Res.",

              radius:40,

            ),

          ],

        ),

      ),

    );

  }

}