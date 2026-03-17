import 'package:flutter/material.dart';
import '../../core/utils/sms_parser.dart';

class TransactionTile extends StatelessWidget {
  final double amount;
  final String date;
  //final Color myColor;

  const TransactionTile({
    super.key,
    required this.amount,
    required this.date,
    //this.myColor = Colors.red,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      child: ListTile(
        leading: const Icon(Icons.currency_rupee),

        title: Text(
          "₹$amount",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: (SmsParser.isRed) ? Colors.red : Colors.green,
          ),
        ),

        subtitle: Text(date),
      ),
    );
  }
}
