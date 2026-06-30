import 'package:qr/qr.dart';

void main() {
  String data = "Hello, Dart!";
  
  // Create a QR code
  final qrCode = QrCode(4, QrErrorCorrectLevel.L)..addData(data);
  final qrImage = QrImage(qrCode);

  print('QR Code for "$data":\n');

  for (var x = 0; x < qrImage.moduleCount; x++) {
    var line = "";
    for (var y = 0; y < qrImage.moduleCount; y++) {
      if (qrImage.isDark(x, y)) {
        line += "██"; // Dark module
      } else {
        line += "  "; // Light module
      }
    }
    print(line);
  }
}
