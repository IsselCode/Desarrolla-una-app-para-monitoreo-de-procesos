import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:ntp/ntp.dart';

const String _PARTS_COLLECTION = "piezas";

class StatisticsState extends ChangeNotifier {

  FirebaseFirestore firestore;

  StatisticsState({
    required this.firestore,
  });

  int okParts = 0;
  int notOkParts = 0;
  int machinesQuantity = 0;
  int linesQuantity = 0;
  List<List<int>> partBySixHourIntervals = List.filled(6, [0,0,0]);

  Future<void> getAllData() async {
    machinesQuantity = await getMachinesQuantity();
    notifyListeners();
    linesQuantity = await getLinesQuantity();
    notifyListeners();
    okParts = await getParts("ok");
    notifyListeners();
    notOkParts = await getParts("no ok");
    notifyListeners();
    partBySixHourIntervals = await getPartsBySixHourIntervals();
    notifyListeners();
  }

  Future<int> getMachinesQuantity() async {
    CollectionReference colRef = firestore.collection("maquinas");
    AggregateQuerySnapshot snap = await colRef.count().get();
    return snap.count ?? 0;
  }

  Future<int> getLinesQuantity() async {
    CollectionReference colRef = firestore.collection("lineas");
    AggregateQuerySnapshot snap = await colRef.count().get();
    return snap.count ?? 0;
  }

  Future<int> getParts(String parts) async {
    // Obtenemos la Hora local
    DateTime currentTime = await getNetworkTime();

    // Obtener el inicio del día (00:00:00)
    DateTime initDate = DateTime(currentTime.year, currentTime.month, currentTime.day);

    // Obtener el final del día (23:59:59)
    DateTime endDate = DateTime(currentTime.year, currentTime.month, currentTime.day, 23, 59, 59);

    // ejecutamos el query con los argumentos correctos
    AggregateQuerySnapshot aggQuerySnap = await query(initDate, endDate, parts);

    // Obtener el número de documentos que cumplen con la condición
    int count = aggQuerySnap.count ?? 0;

    return count;
  }

  Future<List<List<int>>> getPartsBySixHourIntervals() async {

    // Crear una lista para almacenar los conteos por cada hora
    List<List<int>> partList = [];

    // Obtener la hora actual y truncarla a la hora completa (sin minutos ni segundos)
    DateTime currentTime = await getNetworkTime();
    DateTime currentTimeWithoutMinutes = DateTime(currentTime.year, currentTime.month, currentTime.day, currentTime.hour);

    // Iterar sobre las últimas 6 horas
    for (int i = 0; i < 6; i++) {
      // Calcular el inicio y final de la hora actual menos 'i'
      DateTime initDate = currentTimeWithoutMinutes.subtract(Duration(hours: i));
      DateTime endDate = currentTimeWithoutMinutes.subtract(Duration(hours: i - 1));

      // ejecutamos el query con los argumentos correctos
      AggregateQuerySnapshot snapsOk = await query(initDate, endDate, "ok");
      // ejecutamos el query con los argumentos correctos
      AggregateQuerySnapshot snapsNoOk = await query(initDate, endDate, "no ok");

      // Obtener el número de documentos que cumplen con la condición
      int ok = snapsOk.count ?? 0;
      int noOk = snapsNoOk.count ?? 0;

      partList.add([initDate.hour, ok, noOk]);
    }

    return partList;
  }

  // Funcion para la consulta
  Future<AggregateQuerySnapshot> query(DateTime initDate, DateTime endDate, String parts) async {
    // Hacer referencia a la coleccion
    CollectionReference collection = firestore.collection(_PARTS_COLLECTION);

    // Hacer la consulta con un rango de fechas y obtener el conteo
    AggregateQuerySnapshot aggQuerySnap = await collection
        .where('hora_analisis', isGreaterThanOrEqualTo: initDate)
        .where('hora_analisis', isLessThanOrEqualTo: endDate)
        .where("estado", isEqualTo: parts)
        .count().get();
    return aggQuerySnap;
  }





  // obtener hora
  Future<DateTime> getNetworkTime() async {
    try {
      // Obtén la hora exacta desde un servidor NTP
      DateTime ntpTime = await NTP.now();
      // Si estamos en una zona horaria UTC-6, podemos restar 6 horas a la hora UTC.
      DateTime horaLocal = ntpTime.toLocal().subtract(const Duration(hours: 6));
      // Imprime la hora obtenida
      return horaLocal;
    } catch (e) {
      throw UnimplementedError();
    }
  }


}