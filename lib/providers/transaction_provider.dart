import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/transaction.dart';

class TransactionProvider with ChangeNotifier {
  final Box<Transaction> box = Hive.box<Transaction>('transactions');

  List<Transaction> get transactions => box.values.toList();

  double get totalIncome =>
      transactions.where((t) => t.isIncome).fold(0, (p, t) => p + t.amount);

  double get totalExpense =>
      transactions.where((t) => !t.isIncome).fold(0, (p, t) => p + t.amount);

  double get balance => totalIncome - totalExpense;

  void addTransaction(Transaction t) {
    box.add(t);
    notifyListeners();
  }

  void deleteTransaction(Transaction t) {
    t.delete();
    notifyListeners();
  }
}
