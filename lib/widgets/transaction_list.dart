import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../widgets/transaction_item.dart';

class TransactionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);
    final transactions = provider.transactions.reversed.toList();

    if (transactions.isEmpty)
      return Center(child: Text('No transactions yet!'));

    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (ctx, i) => TransactionItem(transactions[i]),
    );
  }
}
