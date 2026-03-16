import 'package:flutter/material.dart';
import 'package:another_telephony/telephony.dart';
import 'features/sms_reader/services/sms_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SmsTestScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SmsTestScreen extends StatefulWidget {
  const SmsTestScreen({super.key});

  @override
  State<SmsTestScreen> createState() => _SmsTestScreenState();
}

class _SmsTestScreenState extends State<SmsTestScreen> {
  final SmsService smsService = SmsService();
  List<SmsMessage> messages = [];

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  Future<void> loadMessages() async {
    bool permissionGranted = await smsService.requestSmsPermission();

    if (permissionGranted) {
      List<SmsMessage> inbox = await smsService.getInboxMessages();

      setState(() {
        messages = inbox;
      });
    } else {
      print("SMS Permission Denied");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SMS Test")),
      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final sms = messages[index];

          return ListTile(
            title: Text(sms.address ?? "Unknown Sender"),
            subtitle: Text(sms.body ?? ""),
          );
        },
      ),
    );
  }
}
