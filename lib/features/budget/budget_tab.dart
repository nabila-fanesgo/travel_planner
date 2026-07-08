import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:travelgo/data/local_db/hive_service.dart';
import 'package:travelgo/data/models/trip.dart';
import 'package:travelgo/data/models/expense.dart';

class BudgetTab extends StatefulWidget {
  final Trip trip;

  const BudgetTab({super.key, required this.trip});

  @override
  State<BudgetTab> createState() => _BudgetTabState();
}

class _BudgetTabState extends State<BudgetTab> {
  List<Expense> _expenses = [];
  double _totalSpent = 0;

  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  void _loadExpenses() {
    setState(() {
      _expenses = HiveService.getExpenses(widget.trip.id);
      _totalSpent = _expenses.fold(0, (sum, exp) => sum + exp.amount);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildDashboard(),
        Expanded(
          child: _expenses.isEmpty
              ? const Center(child: Text('No expenses recorded.', style: TextStyle(color: Colors.grey)))
              : _buildExpenseList(),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: _showAddExpenseDialog,
            icon: const Icon(Icons.add),
            label: const Text('Add Expense'),
            style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
          ),
        ),
      ],
    );
  }

  Widget _buildDashboard() {
    final remaining = widget.trip.budget - _totalSpent;
    final percentUsed = widget.trip.budget > 0 ? (_totalSpent / widget.trip.budget) : 0.0;
    
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.teal.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Budget', style: TextStyle(color: Colors.white70, fontSize: 16)),
              Text('Rp ${widget.trip.budget ~/ 1000}K', style: const TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Remaining', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text('Rp ${remaining ~/ 1000}K', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: percentUsed > 1 ? 1 : percentUsed,
            backgroundColor: Colors.white.withOpacity(0.3),
            color: percentUsed > 0.9 ? Colors.redAccent : Colors.white,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _expenses.length,
      itemBuilder: (context, index) {
        final exp = _expenses[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal.withOpacity(0.1),
              child: const Icon(Icons.receipt, color: Colors.teal),
            ),
            title: Text(exp.category, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(exp.location.isEmpty ? 'No location' : exp.location),
            trailing: Text(
              'Rp ${exp.amount ~/ 1000}K',
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        );
      },
    );
  }

  void _showAddExpenseDialog() {
    final amountController = TextEditingController();
    final categoryController = TextEditingController();
    final locController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Expense'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: amountController,
                  decoration: const InputDecoration(labelText: 'Amount (IDR)'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: 'Category (Food, Transport, etc)'),
                ),
                TextField(
                  controller: locController,
                  decoration: const InputDecoration(labelText: 'Location / Notes'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newExp = Expense(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  tripId: widget.trip.id,
                  amount: double.tryParse(amountController.text) ?? 0,
                  category: categoryController.text,
                  date: DateTime.now(),
                  location: locController.text,
                );
                await HiveService.saveExpense(newExp);
                Navigator.pop(context);
                _loadExpenses();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
