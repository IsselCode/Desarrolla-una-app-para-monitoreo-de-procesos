import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../core/app/decorations/active_neumorphist_decoration.dart';

class CustomPieChart extends StatefulWidget {

  int okParts;
  int notOkParts;

  CustomPieChart({
    super.key,
    required this.okParts,
    required this.notOkParts
  });

  @override
  State<CustomPieChart> createState() => _CustomPieChartState();
}

class _CustomPieChartState extends State<CustomPieChart> {
  bool showOkParts = true;
  bool showPercents = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    int totalParts = widget.okParts + widget.notOkParts;
    double okPercent = (100 / totalParts) * widget.okParts;
    double notOkPercent = (100 / totalParts) * widget.notOkParts;


    return Container(
      height: size.width * 0.6,
      width: size.width * 0.6,
      decoration: activeNeumorphistDecoration(activeRadius: false).copyWith(
        shape: BoxShape.circle,
      ),
      child: Stack(
        children: [
          // PIE CHART
          Center(
            child: SizedBox(
              height: size.width * 0.5,
              width: size.width * 0.5,
              child: PieChart(
                swapAnimationDuration: const Duration(milliseconds: 500), // Optional
                swapAnimationCurve: Curves.linear, // Optional
                PieChartData(
                    sectionsSpace: 0,
                    sections: [
                      PieChartSectionData(
                          title: "${notOkPercent.toStringAsFixed(1)}%",
                          showTitle: showPercents,
                          titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          color: Colors.red,
                          radius: size.width * 0.15,
                          borderSide: BorderSide.none,
                          value: widget.notOkParts.toDouble()
                      ),
                      PieChartSectionData(
                          title: "${okPercent.toStringAsFixed(1)}%",
                          color: Colors.green,
                          showTitle: showPercents,
                          titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          radius: size.width * 0.15,
                          borderSide: BorderSide.none,
                          value: widget.okParts.toDouble()
                      ),
                    ]
                ),
              ),
            ),
          ),
          // DECORATION
          Center(
            child: InkWell(
              onLongPress: () {
                showPercents = !showPercents;
                setState(() {});
              },
              onTap: () {
                showOkParts = !showOkParts;
                setState(() {});
              },
              child: Container(
                height: size.width * 0.25,
                width: size.width * 0.25,
                decoration: activeNeumorphistDecoration(activeRadius: false).copyWith(
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(showOkParts ? widget.okParts.toString() : widget.notOkParts.toString(),
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: size.width * 0.07,
                        color: showOkParts ? Colors.black : Colors.red
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}