
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../model/line_model.dart';

String REFERENCIA_LINEAS = "lineas";

class LinesState extends ChangeNotifier {

  FirebaseFirestore firestore;

  LinesState({
    required this.firestore,
  });

  List<LineModel> productionLines = [];

  Future<void> getAllLines() async {
    CollectionReference ref = firestore.collection(REFERENCIA_LINEAS);
    QuerySnapshot snapshot = await ref.get();

    List<LineModel> tempProductionLines = [];

    for (var doc in snapshot.docs){
      Map<String, dynamic> data = doc.data()! as Map<String, dynamic>;
      LineModel newLine = LineModel(uid: data["uid"], name: data["nombre"], numero: data["numero"]);
      tempProductionLines.add(newLine);
    }

    productionLines = tempProductionLines;
    notifyListeners();
  }

  Future<List<LineModel>> searchLinesWithName(String searchText) async {

    String startText = searchText;
    String endText = searchText + '\uf8ff';

    CollectionReference ref = firestore.collection(REFERENCIA_LINEAS);
    QuerySnapshot snapshot = await ref.orderBy("nombre").
                                       where("nombre", isGreaterThanOrEqualTo: startText).
                                       where("nombre", isLessThanOrEqualTo: endText).
                                       get();

    print(snapshot.docs);

    List<LineModel> tempProductionLines = [];

    for (var doc in snapshot.docs){
      Map<String, dynamic> data = doc.data()! as Map<String, dynamic>;
      LineModel newLine = LineModel(uid: data["uid"], name: data["nombre"], numero: data["numero"]);
      tempProductionLines.add(newLine);
    }

    return tempProductionLines;
  }

  Future<void> addNewLine() async {
    // Referencia a coleccion
    CollectionReference ref = firestore.collection(REFERENCIA_LINEAS);

    // Obtener el documento con el número más alto
    QuerySnapshot querySnapshot = await ref
        .orderBy('numero', descending: true)
        .limit(1)
        .get();

    int newLineNumber = 1;  // Valor por defecto si no hay documentos

    if (querySnapshot.docs.isNotEmpty) {
      // Si existen documentos, tomar el número más alto y sumar 1
      newLineNumber = querySnapshot.docs.first.get('numero') + 1;
    }

    // Crear un nuevo documento con el nuevo número de línea
    DocumentReference docRef = ref.doc();
    Map<String, dynamic> data = {
      "nombre": "linea $newLineNumber",
      "uid": docRef.id,
      "numero": newLineNumber,  // Asignar el número a la línea
    };

    // asignar datos
    await docRef.set(data).then((value) {
      // Crear y guardar nueva linea
      LineModel newLine = LineModel(uid: data["uid"], name: data["nombre"], numero: data["numero"]);
      productionLines.add(newLine);
      // Notificamos a todas las pantallas el cambio
      notifyListeners();
    },);

  }

  Future<void> deleteLine(String uid) async {
    // Referencia a coleccion
    CollectionReference ref = firestore.collection(REFERENCIA_LINEAS);

    await ref.doc(uid).delete().then((value) {
      // Eliminamos la linea de la lista
      productionLines.removeWhere((element) => element.uid == uid,);
      // Notificamos a todas las pantallas el cambio
      notifyListeners();
    },);
  }

}