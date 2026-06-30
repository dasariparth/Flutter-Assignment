import 'dart:io';

void main() async {
  stdout.write('Enter filename to read: ');
  String filename = stdin.readLineSync() ?? '';

  try {
    File file = File(filename);
    String content = await file.readAsString();
    print('--- File Content ---');
    print(content);
  } on FileSystemException {
    print('Error: File "$filename" not found or could not be read.');
  } catch (e) {
    print('An error occurred: $e');
  }
}
