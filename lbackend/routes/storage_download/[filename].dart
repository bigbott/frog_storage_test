import 'dart:io';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(
  RequestContext context,
  String filename,
) async {
  final file = File('storage/$filename');

  if (! file.existsSync()) {
    return Response(statusCode: 404);
  }

  return Response.stream(
    body: file.openRead(),
    headers: {
      'Content-Type': 'audio/mpeg',
      'Content-Disposition': 'inline; filename="$filename"',
    },
  );
}
