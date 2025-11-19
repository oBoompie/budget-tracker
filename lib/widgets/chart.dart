import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import 'package:fl_chart/fl_chart.dart';

class Chart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);
    final transactions = provider.transactions;

    Map<String, double> categoryTotals = {};
    for (var t in transactions) {
      if (!t.isIncome) {
        categoryTotals[t.category] =
            (categoryTotals[t.category] ?? 0) + t.amount;
      }
    }

    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple
    ];

    final sections = categoryTotals.entries
        .map((e) => PieChartSectionData(
              value: e.value,
              color: colors[categoryTotals.keys.toList().indexOf(e.key) %
                  colors.length],
              title: e.key,
            ))
        .toList();

    if (sections.isEmpty) {
      return Center(child: Text('No expense data'));
    }

    return SizedBox(
      height: 200,
      child: PieChart(PieChartData(
        sections: sections,
        sectionsSpace: 2,
        centerSpaceRadius: 40,
      )),
    );
  }
}
