import 'package:another_telephony/telephony.dart';
import 'package:permission_handler/permission_handler.dart';

class SmsService {
  final Telephony telephony = Telephony.instance;

  Future<bool> requestSmsPermission() async {
    var status = await Permission.sms.request();
    return status.isGranted;
  }

  Future<List<SmsMessage>> getInboxMessages() async {
    List<SmsMessage> messages = await telephony.getInboxSms(
      columns: [SmsColumn.ADDRESS, SmsColumn.BODY, SmsColumn.DATE],
      sortOrder: [OrderBy(SmsColumn.DATE, sort: Sort.DESC)],
    );
    print(messages.length);
    return messages;
  }
}
