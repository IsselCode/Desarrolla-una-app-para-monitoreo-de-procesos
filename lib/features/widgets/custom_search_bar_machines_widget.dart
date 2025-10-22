import 'package:flutter/material.dart';
import 'package:python_vision_system_app/features/widgets/widget_container.dart';
import '../production_lines/controller/machines_state.dart';
import '../production_lines/model/machine_model.dart';
import 'custom_icon_button.dart';

class CustomSearchBarMachinesWidget extends SearchDelegate {

  MachineState machineState;

  CustomSearchBarMachinesWidget({
    required this.machineState
  });

  @override
  // TODO: implement searchFieldLabel
  String? get searchFieldLabel => "Buscar";

  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData(
        appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xffECF0F4)
        ),
        scaffoldBackgroundColor: const Color(0xffECF0F4),
        inputDecorationTheme: InputDecorationTheme(
            hintStyle: const TextStyle(fontSize: 13),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0)
        )
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return null;
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 20,),
        CustomIconButton(
            onTap: () {
              Navigator.pop(context);
            },
            icon: Icons.arrow_back_ios_outlined
        ),
      ],
    );
  }

  @override
  Widget buildResults(BuildContext context) {

    return FutureBuilder(
      future: machineState.searchMachinesWithName(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting){
          return Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData) {
          return Center(child: Text("Hubo un error"),);
        }

        if (snapshot.hasData && snapshot.data!.length == 0) {
          return Center(child: Text("No hay maquinas con ese nombre"),);
        }

        List<MachineModel> lista = snapshot.data!;

        return GridView.builder(
          padding: const EdgeInsets.only(bottom: 20, top: 40, right: 20, left: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 40,
              crossAxisSpacing: 20
          ),
          itemCount: lista.length,
          itemBuilder: (context, index) {
            MachineModel machine = lista[index];
            return ContainerWidget(
              image: "assets/images/linea.png",
              name: machine.name,
              onLongPress: () {
                print("desde la barra de busqueda se presiono durante un tiempo");
              },
              onTap: () {

              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const SizedBox();
  }

}