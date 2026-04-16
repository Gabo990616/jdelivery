import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../core/theme/theme.dart';
import '../data/repository/repository.dart';

class LineChartSample2 extends StatefulWidget {
  const LineChartSample2({
    super.key,
    required this.dayValues,
  });

  final List<DayValue> dayValues;

  @override
  State<LineChartSample2> createState() => _LineChartSample2State();
}

class _LineChartSample2State extends State<LineChartSample2> {
  final List<Color> gradientColors = [
    AppColors.contentColorCyan,
    AppColors.contentColorBlue,
  ];

  bool showAvg = false;

  List<int> get yAxisValues => _generateNiceYAxisValues(widget.dayValues);

  double get _maxX {
    if (widget.dayValues.isEmpty) return 0;
    return (widget.dayValues.length - 1).toDouble();
  }

  double get _maxY {
    if (yAxisValues.isEmpty) return 1;
    return (yAxisValues.length - 1).toDouble();
  }

  double _safeMaxRawValue() {
    if (yAxisValues.isNotEmpty && yAxisValues.last > 0) {
      return yAxisValues.last.toDouble();
    }

    if (widget.dayValues.isEmpty) return 1;

    final maxValue = widget.dayValues
        .map((e) => e.value)
        .reduce((a, b) => math.max(a, b));

    return maxValue <= 0 ? 1 : maxValue;
  }

  double _normalizeY(double rawValue) {
    final maxRaw = _safeMaxRawValue();
    return (rawValue / maxRaw) * _maxY;
  }

  double _pickNiceStep(
      double maxValue, {
        int desiredMaxIntervals = 6,
      }) {
    if (maxValue <= 0) return 1;

    final roughStep = maxValue / desiredMaxIntervals;
    final exponent =
    math.pow(10, (math.log(roughStep) / math.ln10).floor()).toDouble();

    const niceMultipliers = [1.0, 2.0, 2.5, 5.0, 10.0];

    for (final multiplier in niceMultipliers) {
      final step = multiplier * exponent;
      final intervals = (maxValue / step).ceil();

      if (intervals <= desiredMaxIntervals) {
        return step;
      }
    }

    return 10 * exponent;
  }

  List<int> _generateNiceYAxisValues(
      List<DayValue> dayValues, {
        int desiredMaxIntervals = 6,
      }) {
    if (dayValues.isEmpty) {
      return [0, 1000, 2000, 3000, 4000, 5000];
    }

    final maxValue = dayValues
        .map((e) => e.value)
        .reduce((a, b) => math.max(a, b));

    if (maxValue <= 0) {
      return [0, 1, 2, 3, 4, 5];
    }

    final step = _pickNiceStep(
      maxValue,
      desiredMaxIntervals: desiredMaxIntervals,
    );

    final intervals = (maxValue / step).ceil();

    return List.generate(
      intervals + 1,
          (index) => (index * step).round(),
    );
  }

  String _removeTrailingZero(String value) {
    if (value.endsWith('.0')) {
      return value.substring(0, value.length - 2);
    }
    return value;
  }

  String _compactNumber(num value) {
    if (value >= 1000000) {
      final result = (value / 1000000).toStringAsFixed(
        value % 1000000 == 0 ? 0 : 1,
      );
      return '${_removeTrailingZero(result)}M';
    }

    if (value >= 1000) {
      final result = (value / 1000).toStringAsFixed(
        value % 1000 == 0 ? 0 : 1,
      );
      return '${_removeTrailingZero(result)}K';
    }

    return _removeTrailingZero(value.toStringAsFixed(1));
  }

  double get _avgRawValue {
    if (widget.dayValues.isEmpty) return 0;

    final total = widget.dayValues.fold<double>(
      0,
          (sum, item) => sum + item.value,
    );

    return total / widget.dayValues.length;
  }

  List<FlSpot> get _mainSpots {
    if (widget.dayValues.isEmpty) {
      return const [FlSpot(0, 0)];
    }

    return widget.dayValues.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      return FlSpot(index.toDouble(), _normalizeY(item.value));
    }).toList();
  }

  List<FlSpot> get _avgSpots {
    if (widget.dayValues.isEmpty) {
      return const [FlSpot(0, 0)];
    }

    final normalizedAvg = _normalizeY(_avgRawValue);

    return List.generate(
      widget.dayValues.length,
          (index) => FlSpot(index.toDouble(), normalizedAvg),
    );
  }

  LineTouchData _buildTouchData({required bool isAvg}) {
    return LineTouchData(
      handleBuiltInTouches: true,
      touchTooltipData: LineTouchTooltipData(
        fitInsideHorizontally: true,
        fitInsideVertically: true,
        getTooltipItems: (touchedSpots) {
          return touchedSpots.map((spot) {
            final index = spot.x.toInt();

            double rawValue = 0;

            if (isAvg) {
              rawValue = _avgRawValue;
            } else if (index >= 0 && index < widget.dayValues.length) {
              rawValue = widget.dayValues[index].value;
            }

            return LineTooltipItem(
              _compactNumber(rawValue),
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            );
          }).toList();
        },
      ),
      getTouchedSpotIndicator: (barData, spotIndexes) {
        return spotIndexes.map((index) {
          return TouchedSpotIndicatorData(
            const FlLine(color: Colors.transparent),
            FlDotData(
              getDotPainter: (spot, percent, bar, index) {
                return FlDotCirclePainter(
                  radius: 6,
                  color: AppColors.contentColorCyan,
                  strokeWidth: 2,
                  strokeColor: Colors.white,
                );
              },
            ),
          );
        }).toList();
      },
    );
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 16,
    );

    final index = value.toInt();

    if (index < 0 || index >= widget.dayValues.length) {
      return const SizedBox.shrink();
    }

    return SideTitleWidget(
      meta: meta,
      child: Text(widget.dayValues[index].day, style: style),
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );

    final index = value.toInt();

    if (index < 0 || index >= yAxisValues.length) {
      return const SizedBox.shrink();
    }

    return Text(
      _compactNumber(yAxisValues[index]),
      style: style,
      textAlign: TextAlign.left,
    );
  }

  LineChartData mainData() {
    return LineChartData(
      lineTouchData: _buildTouchData(isAvg: false),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        horizontalInterval: 1,
        verticalInterval: 1,
        getDrawingHorizontalLine: (value) {
          return const FlLine(
            color: AppColors.mainGridLineColor,
            strokeWidth: 1,
          );
        },
        getDrawingVerticalLine: (value) {
          return const FlLine(
            color: AppColors.mainGridLineColor,
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            reservedSize: 42,
            getTitlesWidget: leftTitleWidgets,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(color: const Color(0xff37434d)),
      ),
      minX: 0,
      maxX: _maxX,
      minY: 0,
      maxY: _maxY,
      lineBarsData: [
        LineChartBarData(
          spots: _mainSpots,
          isCurved: true,
          gradient: LinearGradient(colors: gradientColors),
          barWidth: 5,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors
                  .map((color) => color.withValues(alpha: 0.3))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  LineChartData avgData() {
    return LineChartData(
      lineTouchData: _buildTouchData(isAvg: true),
      gridData: FlGridData(
        show: true,
        drawHorizontalLine: true,
        verticalInterval: 1,
        horizontalInterval: 1,
        getDrawingVerticalLine: (value) {
          return const FlLine(
            color: Color(0xff37434d),
            strokeWidth: 1,
          );
        },
        getDrawingHorizontalLine: (value) {
          return const FlLine(
            color: Color(0xff37434d),
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            reservedSize: 42,
            getTitlesWidget: leftTitleWidgets,
          ),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(color: const Color(0xff37434d)),
      ),
      minX: 0,
      maxX: _maxX,
      minY: 0,
      maxY: _maxY,
      lineBarsData: [
        LineChartBarData(
          spots: _avgSpots,
          isCurved: true,
          gradient: LinearGradient(
            colors: [
              ColorTween(
                begin: gradientColors[0],
                end: gradientColors[1],
              ).lerp(0.2)!,
              ColorTween(
                begin: gradientColors[0],
                end: gradientColors[1],
              ).lerp(0.2)!,
            ],
          ),
          barWidth: 5,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                ColorTween(
                  begin: gradientColors[0],
                  end: gradientColors[1],
                ).lerp(0.2)!.withValues(alpha: 0.1),
                ColorTween(
                  begin: gradientColors[0],
                  end: gradientColors[1],
                ).lerp(0.2)!.withValues(alpha: 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.50,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 36,
              bottom: 12,
            ),
            child: LineChart(showAvg ? avgData() : mainData()),
          ),
        ),
        SizedBox(
          width: 60,
          height: 34,
          child: TextButton(
            onPressed: () {
              setState(() {
                showAvg = !showAvg;
              });
            },
            child: Text(
              'avg',
              style: TextStyle(
                fontSize: 12,
                color: showAvg
                    ? AppColors.primary700.withValues(alpha: 0.5)
                    : AppColors.primary700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}