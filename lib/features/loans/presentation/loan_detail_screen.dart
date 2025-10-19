import 'package:flutter/material.dart';
import '../../../models/loan.dart';
import '../../../utils/interest_calc.dart';

class LoanDetailScreen extends StatefulWidget {
  final Loan loan;

  const LoanDetailScreen({Key? key, required this.loan}) : super(key: key);

  @override
  State<LoanDetailScreen> createState() => _LoanDetailScreenState();
}

class _LoanDetailScreenState extends State<LoanDetailScreen> {
  late Loan _editableLoan;

  @override
  void initState() {
    super.initState();
    _editableLoan = widget.loan;
  }

  Map<String, dynamic> _calculateInterest() {
    final DateTime today = DateTime.now();
    final DateTime loanDate = _editableLoan.loanTakenDate;
    final int daysPassed = today.difference(loanDate).inDays;

    if (daysPassed <= 0) {
      return {
        'daysPassed': 0,
        'totalInterest': 0.0,
        'totalAmount': _editableLoan.principalAmount,
        'elapsedMonths': 0,
      };
    }

    final int months = InterestCalc.elapsedMonths(loanDate, today);
    final double totalInterest = InterestCalc.dailyInterest(
      principal: _editableLoan.principalAmount,
      monthlyRatePercent: _editableLoan.interestRatePerMonth,
      daysPassed: daysPassed,
    );
    final double totalAmount = _editableLoan.principalAmount + totalInterest;

    return {
      'daysPassed': daysPassed,
      'totalInterest': totalInterest,
      'totalAmount': totalAmount,
      'elapsedMonths': months,
    };
  }

  void _updateLoan() {
    _editableLoan.save();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Loan updated successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final calculation = _calculateInterest();
    final int daysPassed = calculation['daysPassed'];
    final double totalInterest = calculation['totalInterest'];
    final double totalAmount = calculation['totalAmount'];

    return Scaffold(
      appBar: AppBar(
        title: Text(_editableLoan.name),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildDetailCard(
            'Loan Details',
            [
              _buildInfoRow('Name:', _editableLoan.name),
              _buildInfoRow(
                'Phone:',
                _editableLoan.phone.isEmpty ? 'N/A' : _editableLoan.phone,
              ),
              _buildInfoRow(
                'Address:',
                _editableLoan.address.isEmpty ? 'N/A' : _editableLoan.address,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildDetailCard(
            'Calculation (As of Today)',
            [
              _buildInfoRow(
                'Loan Date:',
                MaterialLocalizations.of(context)
                    .formatShortDate(_editableLoan.loanTakenDate),
              ),
              _buildInfoRow('Days Passed:', '$daysPassed days'),
              _buildInfoRow(
                'Interest Rate:',
                '${_editableLoan.interestRatePerMonth}% per month',
              ),
              const Divider(thickness: 1, height: 25, color: Colors.grey),
              _buildInfoRow(
                'Principal Amount:',
                '₹${_editableLoan.principalAmount.toStringAsFixed(2)}',
                isAmount: true,
              ),
              _buildInfoRow(
                'Calculated Interest:',
                '₹${totalInterest.toStringAsFixed(2)}',
                isAmount: true,
                color: Colors.amber,
              ),
              const Divider(thickness: 1, height: 25, color: Colors.grey),
              _buildInfoRow(
                'Total Amount Due:',
                '₹${totalAmount.toStringAsFixed(2)}',
                isTotal: true,
              ),
            ],
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _updateLoan,
            icon: const Icon(Icons.save),
            label: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(String title, List<Widget> children) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: const Color(0xFF1E1E1E),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    String label,
    String value, {
    bool isAmount = false,
    bool isTotal = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 19 : 17,
              fontWeight: isAmount || isTotal ? FontWeight.bold : FontWeight.normal,
              color: color ?? (isTotal ? Colors.red : Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}