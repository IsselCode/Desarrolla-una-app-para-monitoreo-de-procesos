import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../model/part_model.dart';

const String PARTS_COLLECTION = "piezas";

class PartsState extends ChangeNotifier {

  FirebaseFirestore firestore;
  String uidMachine;
  String uidLine;

  StreamSubscription? _streamSubscription;

  PartsState({
    required this.firestore,
    required this.uidMachine,
    required this.uidLine
  });

  List<PartModel> streamParts = [];
  List<PartModel> showParts = [];

  bool _filterActivated = false;
  bool get filterActivated => _filterActivated;
  set filterActivated(bool value) {
    _filterActivated = value;

    if (!value){
      showParts = streamParts;
    }

    notifyListeners();
  }

  // Método para iniciar el stream de partes
  void startListening() {
    // Primero, configuro una consulta a Firestore para acceder a la colección llamada 'piezas'.
    _streamSubscription = firestore
        .collection('piezas')  // Accedo a la colección 'piezas' en Firestore.

    // Luego, filtro los documentos para que solo se incluyan aquellos donde el campo 'linea_id' coincida con el ID de la línea que estoy usando.
        .where('linea_id', isEqualTo: uidLine)  // Filtro los documentos por el ID de la línea.

    // También filtro por el ID de la máquina, para asegurarme de que solo obtengo los documentos que pertenecen a la máquina actual.
        .where("maquina_id", isEqualTo: uidMachine)  // Filtro los documentos por el ID de la máquina.

    // Ordeno estos documentos por el campo 'hora_analisis', de manera que los resultados se presenten en orden cronológico.
        .orderBy('hora_analisis', descending: true)  // Ordeno los documentos por la hora de análisis.

    // Limito el número de documentos que quiero recibir a un máximo de 100.
        .limit(100)  // Limito la cantidad de documentos a 100.

    // Ahora, configuro un stream que me permitirá recibir actualizaciones en tiempo real.
        .snapshots()  // Obtengo un stream de actualizaciones en tiempo real de la colección.

    // Me suscribo a este stream para que, cada vez que haya una actualización en los datos, pueda manejarla.
        .listen((snapshot) {
      // Dentro del 'listen', convierto cada documento del snapshot en un objeto de tipo 'PartModel' y actualizo mi lista interna 'streamParts'.
      streamParts = snapshot.docs.map((doc) {
        final data = doc.data()! as Map<String, dynamic>;  // Obtengo los datos del documento en formato de mapa.
        // Creo un nuevo objeto 'PartModel' utilizando los datos del documento y lo agrego a la lista.
        return PartModel(
        uid: doc.id,  // Establezco el ID del documento como UID.
        tiempo_analisis: data['tiempo_analisis'].toDouble(),  // Conviero el tiempo de análisis a un valor double.
        numero_pieza: data['numero_pieza'],  // Obtengo el número de pieza.
        maquina_id: data['maquina_id'],  // Obtengo el ID de la máquina.
        linea_id: data['linea_id'],  // Obtengo el ID de la línea.
        hora_analisis: (data['hora_analisis'] as Timestamp).toDate(),  // Conviero el timestamp a una fecha.
        estado: data['estado'],  // Obtengo el estado de la pieza.
        );
      }).toList();  // Convierto la lista de documentos en una lista de objetos 'PartModel'.

      // Finalmente, notifico a los widgets de la aplicación que la lista 'streamParts' ha cambiado, para que se actualicen con los nuevos datos.

      if (!filterActivated){
        showParts = streamParts;
      }

      notifyListeners();  // Notifico a los listeners que 'streamParts' ha sido actualizado.
    });

  }

  Future<List<PartModel>> searchPartsWithNumber(String searchText) async {
    // Defino las variables startText y endText. endText se usa para crear un rango de búsqueda.
    String startText = searchText;
    String endText = searchText + '\uf8ff';

    // Se realiza una consulta en la colección 'parts' donde el 'linea_id' y 'maquina_id' coinciden con los valores actuales.
    QuerySnapshot snapshots = await firestore
        .collection(PARTS_COLLECTION)
        .where("linea_id", isEqualTo: uidLine)
        .where("maquina_id", isEqualTo: uidMachine)
        // Se filtran las piezas cuyo 'numero_pieza' está dentro del rango definido por startText y endText.
        .where("numero_pieza", isGreaterThanOrEqualTo: startText)
        .where("numero_pieza", isLessThanOrEqualTo: endText)
        // Se ordenan los resultados por 'hora_analisis' en orden descendente y limito los resultados a 10 documentos.
        .orderBy("hora_analisis", descending: true)
        .limit(10)
        .get();

    // Inicializa una lista temporal para almacenar las partes que coinciden con la búsqueda.
    List<PartModel> tempParts = [];

    // Recorre cada documento de la consulta y convierto los datos en un objeto PartModel.
    for (QueryDocumentSnapshot snap in snapshots.docs) {
      final data = snap.data()! as Map<String, dynamic>;

      // Crea una nueva instancia de PartModel con los datos del documento.
      PartModel newPart = PartModel(
        uid: snap.id,
        tiempo_analisis: data["tiempo_analisis"],
        numero_pieza: data["numero_pieza"],
        maquina_id: data["maquina_id"],
        linea_id: data["linea_id"],
        hora_analisis: (data["hora_analisis"] as Timestamp).toDate(),
        estado: data["estado"],
      );

      // Agregas la nueva parte a la lista temporal.
      tempParts.add(newPart);
    }

    // Devuelves la lista de partes que coinciden con la búsqueda.
    return tempParts;
  }

  Future<void> searchPartsByDateRange(List<DateTime> dates) async {

    try {

      QuerySnapshot snapshots = await firestore
          .collection(PARTS_COLLECTION)
          .where("linea_id", isEqualTo: uidLine)
          .where("maquina_id", isEqualTo: uidMachine)
          .where("hora_analisis", isGreaterThanOrEqualTo: dates[0])
          .where("hora_analisis", isLessThanOrEqualTo: dates[1])
          .orderBy("hora_analisis", descending: true)
          .limit(50)
          .get();

      List<PartModel> tempParts = [];

      for (QueryDocumentSnapshot snap in snapshots.docs) {
        final data = snap.data()! as Map<String, dynamic>;

        PartModel newPart = PartModel(
            uid: snap.id,
            tiempo_analisis: data["tiempo_analisis"],
            numero_pieza: data["numero_pieza"],
            maquina_id: data["maquina_id"],
            linea_id: data["maquina_id"],
            hora_analisis: (data["hora_analisis"] as Timestamp).toDate(),
            estado: data["estado"]
        );

        tempParts.add(newPart);
      }

      showParts = tempParts;

      notifyListeners();

    } catch (e) {
      throw Exception();
    }



  }


  @override
  void dispose() {
    // Cancela la suscripción al stream
    _streamSubscription?.cancel();
    _streamSubscription = null; // Asegúrate de que la referencia al stream es eliminada
    super.dispose();
  }


}


// # Obtengo la fecha y hora actual en UTC.
// utc_datetime = datetime.utcnow()
//
// # Obtengo la marca de tiempo actual en segundos
// now_timestamp = time.time()
//
// # AHORA, Calcularemos la diferencia entre la hora local y UTC.
// # hay que convertir la marca de tiempo a una fecha y hora local y se resta la hora UTC correspondiente.
// offset = datetime.fromtimestamp(now_timestamp) - datetime.utcfromtimestamp(now_timestamp)
//
// # Devuelvo la fecha y hora actual en UTC, ajustada según la diferencia calculada.
// return utc_datetime + offset