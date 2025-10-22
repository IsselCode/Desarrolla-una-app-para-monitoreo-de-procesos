import 'package:bottom_sheet/bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:python_vision_system_app/features/production_lines/controller/parts_state.dart';
import 'package:python_vision_system_app/features/production_lines/model/part_model.dart';

import '../../core/app/decorations/active_neumorphist_decoration.dart';
import '../production_lines/view/parts_machine_screen.dart';
import 'custom_icon_button.dart';

class CustomSearchBarPartsMachineWidget extends SearchDelegate {

  PartsState partsState;

  CustomSearchBarPartsMachineWidget({
    required this.partsState,
  });

  @override
  // TODO: implement searchFieldLabel
  String? get searchFieldLabel => "Buscar";

  @override
  ThemeData appBarTheme(BuildContext context) {
    // TODO: implement appBarTheme
    return ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xffECF0F4),
        ),
        scaffoldBackgroundColor: const Color(0xffECF0F4),
        inputDecorationTheme: InputDecorationTheme(
            hintStyle: const TextStyle(fontSize: 13),
            border: const OutlineInputBorder(
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0)
        )
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    // TODO: implement buildActions
    // throw UnimplementedError();
    return [];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    // TODO: implement buildLeading
    // throw UnimplementedError();}
    return Row(
      children: [
        const SizedBox(width: 20,),
        CustomIconButton(
            onTap: () {
              Navigator.pop(context);
            },
            icon: Icons.arrow_back_ios_outlined
        )
      ],
    );
  }

  @override
  Widget buildResults(BuildContext context) {

    return FutureBuilder(
      future: partsState.searchPartsWithNumber(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData){
          return Container();
        }

        List<PartModel> lista = snapshot.data!;

        return ListView.separated(
          separatorBuilder: (context, index) {
            return const SizedBox(height: 20,);
          },
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 20, top: 40, right: 20, left: 20),
          itemCount: lista.length,
          itemBuilder: (context, index) {
            PartModel partModel = lista[index];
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
                                          )
                                          ,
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
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // TODO: implement buildSuggestions
    // throw UnimplementedError();
    return SizedBox();
  }

}