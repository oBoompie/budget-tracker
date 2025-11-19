import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import 'package:intl/intl.dart';
import 'dart:math';

class AddTransactionScreen extends StatefulWidget {
  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  double amount = 0;
  bool isIncome = true;
  String category = 'Others';
  DateTime selectedDate = DateTime.now();

  final categories = ['Food', 'Rent', 'Entertainment', 'Salary', 'Others'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Title'),
                validator: (val) =>
                    val!.isEmpty ? 'Please enter a title' : null,
                onSaved: (val) => title = val!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (val) =>
                    val!.isEmpty ? 'Please enter amount' : null,
                onSaved: (val) => amount = double.parse(val!),
              ),
              DropdownButtonFormField<String>(
                value: category,
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) => setState(() => category = val!),
                decoration: InputDecoration(labelText: 'Category'),
              ),
              SwitchListTile(
                title: Text('Income?'),
                value: isIncome,
                onChanged: (val) => setState(() => isIncome = val),
              ),
              ListTile(
                title:
                    Text('Date: ${DateFormat.yMd().format(selectedDate)}'),
                trailing: Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                  onPressed: _submit, child: Text('Add Transaction'))
            ],
          ),
        ),
      ),
    );
  }

  void _pickDate() async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2020),
        lastDate: DateTime(2100));
    if (picked != null) setState(() => selectedDate = picked);
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final transaction = Transaction(
          id: Random().nextDouble().toString(),
          title: title,
          amount: amount,
          date: selectedDate,
          category: category,
          isIncome: isIncome);
      Provider.of<TransactionProvider>(context, listen: false)
          .addTransaction(transaction);
      Navigator.pop(context);
    }
  }
}
