class PartModel {

  String uid;
  double tiempo_analisis;
  String numero_pieza;
  String maquina_id;
  String linea_id;
  DateTime hora_analisis;
  String estado;

  PartModel({
    required this.uid,
    required this.tiempo_analisis,
    required this.numero_pieza,
    required this.maquina_id,
    required this.linea_id,
    required this.hora_analisis,
    required this.estado
});

}