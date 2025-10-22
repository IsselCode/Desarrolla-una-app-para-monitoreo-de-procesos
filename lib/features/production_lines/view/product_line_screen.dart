import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:python_vision_system_app/core/app/decorations/active_neumorphist_decoration.dart';
import 'package:python_vision_system_app/features/production_lines/controller/lines_state.dart';
import 'package:python_vision_system_app/features/production_lines/model/line_model.dart';
import 'package:python_vision_system_app/features/production_lines/view/general_statistics.dart';
import 'package:python_vision_system_app/features/production_lines/view/line_machine_screen.dart';
import 'package:python_vision_system_app/features/widgets/custom_icon_button.dart';
import 'package:python_vision_system_app/features/widgets/custom_search_bar_lines_widget.dart';
import 'package:python_vision_system_app/features/widgets/widget_container.dart';

class ProductLineScreen extends StatelessWidget {
  const ProductLineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LinesState linesState = context.watch();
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
                    icon: Icons.dashboard_outlined,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => GeneralStatistics.init(context),));
                    },
                  )
                ],
              ),
            ),
            /// Titulo
            const Expanded(
              flex: 3,
              child: Text("Líneas de Producción", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), textAlign: TextAlign.center,),
            ),
            /// Acciones
            Expanded(
              child: Row(
                children: [
                  CustomIconButton(
                    icon: Icons.add_outlined,
                    onTap: () {

                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            titleTextStyle: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 18,
                            ),
                            title: Text(
                              "Estás a punto de crear una nueva línea",
                              textAlign: TextAlign.center,
                            ),
                            actionsPadding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25)
                            ),
                            actionsAlignment: MainAxisAlignment.spaceBetween,
                            actions: [
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                        decoration: activeNeumorphistDecoration(bottomLeft: 25),
                                        child: Text(
                                          "Cancelar",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 16
                                          ),
                                          textAlign: TextAlign.center,
                                        )
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 1,),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () async {
                                        await linesState.addNewLine();
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                          padding: EdgeInsets.symmetric(vertical: 10),
                                          decoration: activeNeumorphistDecoration(bottomRight: 25),
                                          child: const Text(
                                            "Aceptar",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500
                                            ),
                                            textAlign: TextAlign.center,
                                          )
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          );
                        },
                      );

                    },
                  ),
                  const SizedBox(width: 5,),
                  CustomIconButton(
                    icon: Icons.search_outlined,
                    onTap: () {
                      showSearch(
                        context: context,
                        delegate: CustomSearchBarLinesWidget()
                      );
                    },
                  ),
                ],
              ),
            )
          ],
        )
      ),
      body: GridView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 20, top: 40, right: 20, left: 20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 40,
          mainAxisExtent: 140,
          crossAxisSpacing: 20
        ),
        itemCount: linesState.productionLines.length,
        itemBuilder: (context, index) {
          LineModel lineModel = linesState.productionLines[index];
          return ContainerWidget(
            image: "assets/images/linea.png",
            name: lineModel.name,
            onLongPress: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    titleTextStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 18,
                    ),
                    title: Text(
                      "Estás a punto de eliminar la ${lineModel.name}",
                      textAlign: TextAlign.center,
                    ),
                    actionsPadding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)
                    ),
                    actionsAlignment: MainAxisAlignment.spaceBetween,
                    actions: [
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  decoration: activeNeumorphistDecoration(bottomLeft: 25),
                                  child: Text(
                                    "Cancelar",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16
                                    ),
                                    textAlign: TextAlign.center,
                                  )
                              ),
                            ),
                          ),
                          const SizedBox(height: 1,),
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                await linesState.deleteLine(lineModel.uid);
                                Navigator.pop(context);
                              },
                              child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  decoration: activeNeumorphistDecoration(bottomRight: 25),
                                  child: const Text(
                                    "Eliminar",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500
                                    ),
                                    textAlign: TextAlign.center,
                                  )
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  );
                },
              );
            },
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LineMachineScreen.init(context, lineModel),)
              );
            },
          );
        },
      ),
    );
  }
}