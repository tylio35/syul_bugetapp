import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String? _selectedCategory;
  bool _isIncome = false;
  DateTime _selectedDate = DateTime.now();

  final List<String> _incomeCategories = ['Salariu', 'Bonus', 'Investiții', 'Altele'];
  final List<String> _expenseCategories = ['Mâncare', 'Transport', 'Locuință', 'Sănătate', 'Divertisment', 'Altele'];

  List<String> get _categories => _isIncome ? _incomeCategories : _expenseCategories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Adauga Tranzactie'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade100, Colors.teal.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Titlu'),
              ),
              TextField(
                controller: _amountController,
                decoration: InputDecoration(labelText: 'Suma'),
                keyboardType: TextInputType.number,
              ),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(labelText: 'Categorie'),
                items: _categories.map((category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),
              Row(
                children: [
                  Text('Venit'),
                  Switch(
                    value: _isIncome,
                    onChanged: (value) {
                      setState(() {
                        _isIncome = value;
                        _selectedCategory = null; // Reset category when switching type
                      });
                    },
                  ),
                  Text('Cheltuiala'),
                ],
              ),
              ElevatedButton(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2101),
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedDate = picked;
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Selecteaza Data: ${_selectedDate.toLocal()}'.split(' ')[0]),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final title = _titleController.text;
                  final amount = double.tryParse(_amountController.text) ?? 0;
                  final category = _selectedCategory ?? '';

                  if (title.isNotEmpty && amount > 0 && category.isNotEmpty) {
                    final transaction = BudgetTransaction(
                      title: title,
                      amount: amount,
                      category: category,
                      date: _selectedDate,
                      isIncome: _isIncome,
                    );
                    Provider.of<TransactionProvider>(context, listen: false).addTransaction(transaction);
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: Text('Salveaza'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}