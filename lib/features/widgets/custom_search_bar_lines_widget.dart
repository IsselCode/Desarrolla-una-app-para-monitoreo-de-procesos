import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:python_vision_system_app/features/widgets/widget_container.dart';

import '../../core/app/decorations/active_neumorphist_decoration.dart';
import '../production_lines/controller/lines_state.dart';
import '../production_lines/model/line_model.dart';
import 'custom_icon_button.dart';

class CustomSearchBarLinesWidget extends SearchDelegate {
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
    LinesState linesState = context.read();
    print("holaa");
    // TODO: implement buildResults
    // throw UnimplementedError();
    return FutureBuilder(
      future: linesState.searchLinesWithName(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData){
          return Container();
        }

        List<LineModel> lista = snapshot.data!;

        return GridView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 20, top: 40, right: 20, left: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 40,
              mainAxisExtent: 140,
              crossAxisSpacing: 20
          ),
          itemCount: lista.length,
          itemBuilder: (context, index) {
            LineModel lineModel = lista[index];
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
                print(lineModel.name);
              },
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