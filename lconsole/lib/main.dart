import 'dart:io';
import 'package:http/http.dart' as http;

Future<void> upload(File file) async {
  final uri = Uri.parse('http://localhost:8080/storage_upload');

  final request = http.MultipartRequest('POST', uri);

  request.files.add(
    await http.MultipartFile.fromPath(
      'file', 
      file.path,
      contentType: null, // optional, can set audio/mpeg
    ),
  );

  final response = await request.send();

  if (response.statusCode == 200) {
    final responseBody = await response.stream.bytesToString();
    print('Uploaded: $responseBody');
  } else {
    print('Upload failed: ${response.statusCode}');
  }
}

void main(List<String> args) {
  final file = File('test.mp3');
  upload(file);
}
