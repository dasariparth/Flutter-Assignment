import 'package:path/path.dart' as p;

void main() {
  String fullPath = 'C:/Users/Documents/DartProjects/assignment/task35.dart';

  print('Full Path: $fullPath');
  print('Directory: ${p.dirname(fullPath)}');
  print('Filename: ${p.basename(fullPath)}');
  print('Extension: ${p.extension(fullPath)}');
  print('Filename without Extension: ${p.basenameWithoutExtension(fullPath)}');

  // Joining paths
  String newPath = p.join('C:', 'Users', 'Downloads', 'new_file.txt');
  print('Joined Path: $newPath');
}
