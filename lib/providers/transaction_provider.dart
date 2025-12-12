import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../database/database_helper.dart';

class TransactionProvider with ChangeNotifier {
  List<BudgetTransaction> _transactions = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<BudgetTransaction> get transactions => _transactions;

  Future<void> loadTransactions() async {
    _transactions = await _dbHelper.getTransactions();
    notifyListeners();
  }

  Future<void> addTransaction(BudgetTransaction transaction) async {
    await _dbHelper.insertTransaction(transaction);
    await loadTransactions();
  }

  Future<void> updateTransaction(BudgetTransaction transaction) async {
    await _dbHelper.updateTransaction(transaction);
    await loadTransactions();
  }

  Future<void> deleteTransaction(int id) async {
    await _dbHelper.deleteTransaction(id);
    await loadTransactions();
  }

  double get totalIncome {
    return _transactions.where((t) => t.isIncome).fold(0, (sum, t) => sum + t.amount);
  }

  double get totalExpenses {
    return _transactions.where((t) => !t.isIncome).fold(0, (sum, t) => sum + t.amount);
  }

  double get balance => totalIncome - totalExpenses;
}