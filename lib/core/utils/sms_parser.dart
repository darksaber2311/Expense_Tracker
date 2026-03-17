class SmsParser {
  static bool isRed = true;
  static bool isTransactionSms(String body) {
    body = body.toLowerCase();

    return body.contains("debited") ||
        body.contains("credited") ||
        // body.contains("spent") ||
        //body.contains("withdrawn") ||
        //body.contains("upi") ||
        body.contains("A/C");
    // body.contains("inr");
  }

  static double extractAmount(String body) {
    RegExp regex = RegExp(r'(?:by|inr|rs\.)\s*(\d+)');
    RegExp regex2 = RegExp(r'(credited|recieved)');
    final match = regex.firstMatch(body.toLowerCase());
    final match2 = regex2.firstMatch(body.toLowerCase());
    if (match2 != null) {
      isRed = false;
    } else {
      isRed = true;
    }
    if (match != null) {
      return double.parse(match.group(1)!);
    }

    return 0;
  }
}
