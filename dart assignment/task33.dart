import 'package:intl/intl.dart';

void main() {
  DateTime now = DateTime.now();

  // Date Formatting
  print('Current Date (US): ${DateFormat.yMMMMd('en_US').add_jm().format(now)}');
  print('Current Date (FR): ${DateFormat.yMMMMd('fr_FR').add_jm().format(now)}');

  // Number Formatting
  double price = 1234567.89;
  var usCurrency = NumberFormat.currency(locale: 'en_US', symbol: '\$');
  var indianCurrency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

  print('Price (US): ${usCurrency.format(price)}');
  print('Price (IN): ${indianCurrency.format(price)}');
}
