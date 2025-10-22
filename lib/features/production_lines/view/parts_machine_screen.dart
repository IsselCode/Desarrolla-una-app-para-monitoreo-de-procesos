import 'package:bottom_sheet/bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';
import 'package:provider/provider.dart';
import 'package:python_vision_system_app/core/app/decorations/active_neumorphist_decoration.dart';
import 'package:python_vision_system_app/features/production_lines/model/machine_model.dart';
import 'package:python_vision_system_app/features/production_lines/model/part_model.dart';
import 'package:python_vision_system_app/features/widgets/custom_search_bar_parts_machine_widget.dart';

import '../../widgets/custom_icon_button.dart';
import '../controller/parts_state.dart';

class PartsMachineScreen extends StatefulWidget {

  MachineModel machine;

  PartsMachineScreen._({required this.machine});

  static Widget init(BuildContext context, MachineModel machine) {
    return ChangeNotifierProvider(
      create: (context) => PartsState(
          firestore: context.read(),
          uidMachine: machine.uid,
          uidLine: machine.lineaId
        )..startListening(),
      builder: (context, child) => PartsMachineScreen._(machine: machine),
    );
  }

  @override
  State<PartsMachineScreen> createState() => _PartsMachineScreenState();
}

class _PartsMachineScreenState extends State<PartsMachineScreen> {

  @override
  void dispose() {
    // Ya no es necesario llamar a dispose manualmente sobre el Provider.
    // Se maneja automáticamente por el ChangeNotifierProvider.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    PartsState partsState = context.watch();

    return Scaffold(
      backgroundColor: const Color(0xffECF0F4),
      appBar: AppBar(
        backgroundColor: const Color(0xffECF0F4),
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: Row(
          children: [
            /// Botón para regresar
            Expanded(
                child: Row(
                  children: [
                    CustomIconButton(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        icon: Icons.arrow_back_ios_outlined
                    ),
                  ],
                )
            ),
            /// Titulo
            Expanded(
                flex: 3,
                child: Text(
                  "Piezas de ${widget.machine.name}",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                )
            ),

            /// Acciones
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!partsState.filterActivated)
                    ...[
                      /// Filtrar por rango de fecha
                      CustomIconButton(
                          onTap: () async {

                            List<DateTime>? result = await showOmniDateTimeRangePicker(
                              context: context,
                              // Inicio de Segunda fecha
                              endInitialDate: DateTime.now(),
                              // Maximo de segunda fecha
                              endLastDate: DateTime.now(),
                              // Minimo de segunda fecha
                              endFirstDate: DateTime.now().subtract(const Duration(days: 30)),

                              // Inicio de primer fecha
                              startInitialDate: DateTime.now(),
                              // Maximo de primer fecha
                              startLastDate: DateTime.now(),
                              // Minimo de primer fecha
                              startFirstDate: DateTime.now().subtract(const Duration(days: 30)),

                              // Evitar que al presionar el barrier se quite el dialogo
                              barrierDismissible: false,
                              // Aplicar intervalos de 60 segundos en los minutos para que
                              // solo se puedan cambiar las horas
                              minutesInterval: 60,
                              // desactivar modo de 24 horas
                              is24HourMode: false,
                              // forzamos los 2 digitos
                              isForce2Digits: true,
                              // aplicamos un radio de 25 a todo el container
                              borderRadius: const BorderRadius.all(Radius.circular(25)),
                            );

                            if (result != null){
                              partsState.filterActivated = true;
                              await partsState.searchPartsByDateRange(result);
                            }

                          },
                          icon: Icons.calendar_month_outlined
                      ),
                      const SizedBox(width: 5,),
                      /// BUSCAR Piezas por Numero
                      CustomIconButton(
                          onTap: () {
                            showSearch(
                                context: context,
                                delegate: CustomSearchBarPartsMachineWidget(partsState: partsState)
                            );
                          },
                          icon: Icons.search_outlined
                      ),
                    ],
                  if (partsState.filterActivated)
                  CustomIconButton(
                      onTap: () {
                        partsState.filterActivated = false;
                      },
                      icon: Icons.cancel_outlined
                  ),
                ],
              ),
            )

          ],
        ),
      ),
      body: ListView.separated(
        separatorBuilder: (context, index) {
          return const SizedBox(height: 20,);
        },
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 20, top: 40, right: 20, left: 20),
        itemCount: partsState.showParts.length,
        itemBuilder: (context, index) {
          PartModel partModel = partsState.showParts[index];
          return ListTilePartWidget(
            onTap: () {
              showFlexibleBottomSheet(
                bottomSheetColor: Colors.transparent,
                context: context,
                initHeight: 0.25,
                minHeight: 0.25,
                maxHeight: 0.25,
                builder: (context, scrollController, bottomSheetOffset) {
                  return Container(
                    decoration: activeNeumorphistDecoration(topRight: 25, topLeft: 25),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Center(
                            child: Container(
                              child: Row(
                                children: [
                                  Container(
                                    height: 90,
                                    width: 90,
                                    decoration: activeNeumorphistDecoration(radius: 25),
                                    child: Image.asset("assets/images/partes.png"),
                                  ),
                                  const SizedBox(width: 20,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      /// HORA
                                      RichText(
                                        text: TextSpan(
                                          text: "Hora: ",
                                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                                          children: [
                                            TextSpan(
                                              text: DateFormat("HH:mm").format(partModel.hora_analisis),
                                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal),
                                            )
                                          ]
                                        ),
                                      ),
                                      /// ESTADO
                                      RichText(
                                        text: TextSpan(
                                            text: "Estado: ",
                                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                                            children: [
                                              TextSpan(
                                                text: partModel.estado,
                                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal),
                                              )
                                            ]
                                        ),
                                      ),
                                      /// TIEMPO
                                      RichText(
                                        text: TextSpan(
                                            text: "Tiempo: ",
                                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                                            children: [
                                              TextSpan(
                                                text: "${partModel.tiempo_analisis}s",
                                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal),
                                              )
                                            ]
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        /// TITULO Y COLOR DE ESTADO
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SizedBox(width: 20,),
                              Text(partModel.numero_pieza, style: TextStyle(fontWeight: FontWeight.bold),),
                              StateColorPartWidget(isOK: partModel.estado == "ok" ? true : false, radius: 10,)
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            partNumber: partModel.numero_pieza,
            isOK: partModel.estado == "ok" ? true : false,
          );
        },
      ),
    );
  }
}


class ListTilePartWidget extends StatelessWidget {

  VoidCallback onTap;
  bool isOK;
  String partNumber;

  ListTilePartWidget({
    super.key,
    required this.onTap,
    required this.isOK,
    required this.partNumber
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Imagen de pieza
          Container(
            height: 90,
            width: 90,
            decoration: activeNeumorphistDecoration(radius: 25),
            child: Image.asset("assets/images/partes.png"),
          ),
          /// Numero de seríe de pieza
          Text(partNumber, style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
          /// Colores de estado
          StateColorPartWidget(
            isOK: isOK
          ),
        ],
      ),
    );
  }
}

class StateColorPartWidget extends StatelessWidget {

  bool isOK;
  double radius;

  StateColorPartWidget({
    super.key,
    required this.isOK,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5,
      shape: const CircleBorder(),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: isOK ? Colors.green : Colors.red,
      ),
    );
  }
}
