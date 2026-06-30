import 'dart:io';

void main() async {
  String filePath = 'example.txt';
  String contentToWrite = 'Hello! This is data written using dart:io.\nDate: ${DateTime.now()}';

  try {
    // Writing to file
    print('Writing to $filePath...');
    File file = File(filePath);
    await file.writeAsString(contentToWrite);
    print('Data written successfully.\n');

    // Reading from file
    print('Reading from $filePath...');
    String readContent = await file.readAsString();
    print('--- Content ---');
    print(readContent);

  } on FileSystemException catch (e) {
    print('File System Error: ${e.message}');
  } catch (e) {
    print('An unexpected error occurred: $e');
  }
}
