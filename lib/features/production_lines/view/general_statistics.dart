import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:python_vision_system_app/core/app/decorations/active_neumorphist_decoration.dart';
import 'package:python_vision_system_app/features/production_lines/controller/statistics_state.dart';

import '../../widgets/custom_bar_chart.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_pie_chart.dart';

class GeneralStatistics extends StatelessWidget {

  GeneralStatistics._();

  static Widget init(BuildContext context){
    return ChangeNotifierProvider(
      create: (context) => StatisticsState(
        firestore: context.read(),
      )..getAllData(),
      builder: (context, child) => GeneralStatistics._(),
    );
  }

  @override
  Widget build(BuildContext context) {
    StatisticsState statisticsState = context.watch();

    return Scaffold(
      backgroundColor: const Color(0xffECF0F4),
      appBar: AppBar(
          backgroundColor: const Color(0xffECF0F4),
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          titleSpacing: 20,
          title: Row(
            children: [
              /// Botón de Estadisticas
              Expanded(
                child: Row(
                  children: [
                    CustomIconButton(
                      icon: Icons.arrow_back_ios_outlined,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    )
                  ],
                ),
              ),
              /// Titulo
              const Expanded(
                flex: 3,
                child: Text("Estadísticas", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), textAlign: TextAlign.center,),
              ),
              /// Acciones
              const Expanded(child: const SizedBox())
            ],
          )
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 50),
        child: Center(
          child: Column(
            children: [
              /// Legend Items
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LegendItem(color: Colors.green, title: "Ok",),
                  const SizedBox(width: 30,),
                  LegendItem(color: Colors.red, title: "No Ok",),
                ],
              ),
              const SizedBox(height: 30,),
              /// Pie Chart
              CustomPieChart(
                okParts: statisticsState.okParts,
                notOkParts: statisticsState.notOkParts,
              ),
              const SizedBox(height: 20,),
              /// 1.0 Barras
              /// Hora | Ok | Not Ok
              CustomBarChart(
                data: statisticsState.partBySixHourIntervals,
              ),
              const SizedBox(height: 20,),
              /// Contenedores
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    StatisticsContainerWidget(
                        icon: Icons.inventory_2_outlined,
                        title: "Piezas",
                        value: statisticsState.okParts + statisticsState.notOkParts
                    ),
                    const SizedBox(height: 20,),
                    StatisticsContainerWidget(
                      icon: Icons.inventory_2_outlined,
                      title: "Líneas",
                      value: statisticsState.linesQuantity
                    ),
                    const SizedBox(height: 20,),
                    StatisticsContainerWidget(
                      icon: Icons.inventory_2_outlined,
                      title: "Maquinas",
                      value: statisticsState.machinesQuantity
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class LegendItem extends StatelessWidget {

  Color color;
  String title;

  LegendItem({
    super.key,
    required this.color,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: color
          ),
        ),
        const SizedBox(width: 10,),
        Text(title)
      ],
    );
  }
}

class StatisticsContainerWidget extends StatelessWidget {

  IconData icon;
  String title;
  int value;

  StatisticsContainerWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: activeNeumorphistDecoration(radius: 15),
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10,),
          Text(title),
          Spacer(),
          Text(value.toString())
        ],
      ),
    );
  }
}



