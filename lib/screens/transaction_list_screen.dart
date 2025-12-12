import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';

class TransactionListScreen extends StatelessWidget {
  const TransactionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Lista Tranzactii'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: provider.transactions.length,
        itemBuilder: (context, index) {
          final transaction = provider.transactions[index];
          return ListTile(
            title: Text(transaction.title),
            subtitle: Text('${transaction.category} - ${transaction.date.toLocal()}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '\$${transaction.amount.toStringAsFixed(2)}',
                  style: TextStyle(color: transaction.isIncome ? Colors.green : Colors.red),
                ),
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    provider.deleteTransaction(transaction.id!);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}