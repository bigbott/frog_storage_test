import 'dart:io';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async{

final form = await context.request.formData();

  final file = form.files['file'];
  if (file == null) {
    return Response(statusCode: 400, body: 'No file');
  }

  final filename = file.name; 
  final bytes = await file.readAsBytes();

   final path = 'storage/$filename';

  final savedFile = File(path);
  await savedFile.writeAsBytes(bytes);

  return Response(body: 'File: $filename succesfully uploaded!');
  
}
