import 'package:flutter/material.dart';
import 'package:another_telephony/telephony.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/sms_parser.dart';
import '../../sms_reader/services/sms_service.dart';
import '../../../shared/widgets/transaction_tile.dart';
import 'package:grouped_list/grouped_list.dart';
import '../../transactions/model/transaction.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final SmsService smsService = SmsService();

  List<SmsMessage> transactionMessages = [];

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    bool permissionGranted = await smsService.requestSmsPermission();

    if (!permissionGranted) {
      print("Permission Denied");
      return;
    }

    List<SmsMessage> messages = await smsService.getInboxMessages();

    List<SmsMessage> filtered = [];

    for (var sms in messages) {
      String body = sms.body ?? "";

      if (SmsParser.isTransactionSms(body)) {
        filtered.add(sms);
      }
    }

    setState(() {
      transactionMessages = filtered;
    });
  }

  List<Transaction> getTransactions() {
    return transactionMessages.map((sms) {
      double amount = SmsParser.extractAmount(sms.body ?? "");
      DateTime date = DateTime.fromMillisecondsSinceEpoch(sms.date ?? 0);

      return Transaction(amount: amount, date: date);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final transactions = getTransactions();

    return Scaffold(
      appBar: AppBar(title: const Text("SMS Expense Tracker")),

      body: GroupedListView<Transaction, DateTime>(
        elements: transactions,

        // 🔹 Group by month
        groupBy: (tx) => DateTime(tx.date.year, tx.date.month),

        // 🔹 Sort groups (latest first)
        groupComparator: (d1, d2) => d2.compareTo(d1),

        // 🔹 Sort items inside group
        itemComparator: (t1, t2) => t2.date.compareTo(t1.date),

        order: GroupedListOrder.DESC,

        // 🔹 Month Header
        groupSeparatorBuilder: (DateTime date) {
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              DateFormat('MMMM yyyy').format(date),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          );
        },

        // 🔹 Each transaction tile
        itemBuilder: (context, Transaction tx) {
          return TransactionTile(
            amount: tx.amount,
            date: DateFormat('dd MMM yyyy').format(tx.date),
          );
        },
      ),
    );
  }
}
