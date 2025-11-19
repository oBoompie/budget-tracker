import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';

class TransactionItem extends StatelessWidget {
  final Transaction transaction;
  TransactionItem(this.transaction);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context, listen: false);
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: transaction.isIncome ? Colors.green : Colors.red,
          child: Padding(
            padding: EdgeInsets.all(6),
            child: FittedBox(
                child: Text('\$${transaction.amount.toStringAsFixed(2)}')),
          ),
        ),
        title: Text(transaction.title),
        subtitle:
            Text('${transaction.category} • ${DateFormat.yMd().format(transaction.date)}'),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          color: Colors.grey,
          onPressed: () => provider.deleteTransaction(transaction),
        ),
      ),
    );
  }
}
