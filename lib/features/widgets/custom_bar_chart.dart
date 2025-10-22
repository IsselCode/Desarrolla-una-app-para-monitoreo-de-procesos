import 'package:fl_chart/fl_chart.dart'; // Importa la librería FL Chart, que se usa para crear gráficos en Flutter
import 'package:flutter/material.dart'; // Importa Flutter para crear interfaces gráficas

import '../../core/app/decorations/active_neumorphist_decoration.dart'; // Importa una decoración personalizada llamada activeNeumorphistDecoration

// Define una clase llamada CustomBarChart que es un widget sin estado (StatelessWidget)
class CustomBarChart extends StatelessWidget {

  // Define una lista de listas de enteros que será usada para los datos del gráfico
  List<List<int>> data;

  // Constructor de la clase, requiere que se pase la lista de datos (data)
  CustomBarChart({
    super.key, // Llave para identificar el widget en el árbol de widgets
    required this.data, // Parámetro obligatorio que inicializa la variable data
  });

  /// 2.0 Método build que construye el widget que se mostrará en la pantalla
  @override
  Widget build(BuildContext context) {

    // Llama al método obtenerValorMasAlto para encontrar el valor más alto en la lista de datos
    int valorMasAlto = obtenerValorMasAlto(data);

    // Retorna un widget contenedor que envuelve el gráfico
    return Container(
      margin: EdgeInsets.all(20), // Define márgenes alrededor del contenedor
      padding: EdgeInsets.symmetric(vertical: 10), // Define un padding vertical
      height: 200, // Altura fija del contenedor
      width: double.infinity, // Ancho que ocupa todo el espacio disponible
      decoration: activeNeumorphistDecoration(radius: 25), // Aplica una decoración personalizada con un radio de 25
      child: BarChart( // Widget que muestra un gráfico de barras
          swapAnimationCurve: Curves.linear, // Define la curva de animación como lineal (opcional)
          swapAnimationDuration: const Duration(milliseconds: 500), // Define la duración de la animación (opcional)
          BarChartData( // Configura los datos y el diseño del gráfico
              maxY: valorMasAlto.toDouble(), // El valor máximo en el eje Y del gráfico es el valor más alto encontrado
              minY: 0, // El valor mínimo en el eje Y es 0
              titlesData: FlTitlesData( // Configura los títulos de los ejes
                show: true, // Muestra los títulos de los ejes
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false),), // Oculta los títulos del eje derecho
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false),), // Oculta los títulos del eje superior
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false,),), // Oculta los títulos del eje izquierdo
                bottomTitles: AxisTitles( // Muestra los títulos del eje inferior
                  sideTitles: SideTitles(
                    showTitles: true, // Muestra los títulos en el eje inferior
                    getTitlesWidget: (value, meta) => bottomTitles(value, meta, data), // Llama a la función bottomTitles para generar los títulos del eje X
                    reservedSize: 42, // Tamaño reservado para los títulos en el eje X
                  ),
                ),
              ),
              borderData: FlBorderData(
                show: false, // Oculta los bordes del gráfico
              ),
              gridData: const FlGridData(show: false), // Oculta las líneas de la cuadrícula
              barGroups: List.generate( // Genera un grupo de barras basado en la longitud de los datos
                data.length, // Cantidad de grupos de barras a generar
                    (index) {
                  return customBarChartGroupData(
                      data[index][1].toDouble(), // Valor del primer conjunto de datos (por ejemplo, "Ok")
                      data[index][2].toDouble(), // Valor del segundo conjunto de datos (por ejemplo, "No Ok")
                      index // Índice actual del grupo de barras
                  );
                },
              )
          )
      ),
    );
  }

  /// Método que genera los grupos de barras personalizados
  BarChartGroupData customBarChartGroupData(double toYOk, toYNoOk, index) {
    return BarChartGroupData(
      barsSpace: 4, // Espacio entre las barras del grupo
      x: index, // Define la posición de las barras en el eje X
      barRods: [ // Lista de barras en un grupo
        BarChartRodData(
          toY: toYOk, // Altura de la barra "Ok"
          color: Colors.green, // Color de la barra "Ok" (verde)
          width: 20, // Ancho de la barra
        ),
        BarChartRodData(
          toY: toYNoOk, // Altura de la barra "No Ok"
          color: Colors.red, // Color de la barra "No Ok" (rojo)
          width: 20, // Ancho de la barra
        ),
      ],
    );
  }

  /// Método que obtiene el valor más alto de los datos
  int obtenerValorMasAlto(List<List<int>> listas) {

    // Obtenemos una lista que contenga sublistas con solamente los valores a comparar (índices 1 y 2)
    List<List<int>> subLista = listas.map((lista) => lista.sublist(1, 3),).toList();

    // Obtenemos una lista con los valores más altos de cada sublista
    List<int> maximosPorSublista = subLista.map((lista) => lista.reduce((a, b) => a > b ? a : b),).toList();

    // Encontramos el valor máximo entre todos los máximos obtenidos
    int maximoFinal = maximosPorSublista.reduce((a, b) => a > b ? a : b);

    // Retornamos el valor máximo final
    return maximoFinal;
  }

  /// Método que genera los títulos para el eje inferior (X)
  Widget bottomTitles(double value, TitleMeta meta, List<List<int>> data) {

    // Crea una lista de títulos basados en la primera columna de los datos
    List<String> titles = data.map((lista) => "${lista[0].toString()}:00",).toList();

    // Widget de texto que representa el título en el eje X
    final Widget text = Text(
      titles[value.toInt()].padLeft(2, "0"), // Formatea el título (hora) con ceros a la izquierda
      style: const TextStyle(
        color: Color(0xff7589a2), // Color del texto del título
        fontWeight: FontWeight.bold, // Estilo de fuente en negrita
        fontSize: 14, // Tamaño de la fuente
      ),
    );

    // Retorna el widget SideTitleWidget, que posiciona el título en el eje X
    return SideTitleWidget(
      axisSide: meta.axisSide, // Define en qué lado del eje se muestra el título
      space: 16, // Espacio entre el título y el gráfico
      child: text, // El texto del título
    );
  }

}
