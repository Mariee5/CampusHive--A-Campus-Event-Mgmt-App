import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

class UploadService {
  final String uploadUrl = "https://backend-pn8ih.kinsta.app/upload";
  final String fetchEventsUrl = "https://backend-pn8ih.kinsta.app/get-events";
  final String extractTextUrl = "https://backend-pn8ih.kinsta.app/analyze-poster";

  // Main method to upload image and extract text
  Future<Map<String, dynamic>> uploadAndExtractText(File imageFile) async {
    try {
      // First upload the image
      final uploadResult = await _uploadImage(imageFile);
      if (!uploadResult['success']) {
        return uploadResult;
      }

      // Then extract text
      return await _extractTextFromImage(imageFile);
    } catch (e) {
      return {'success': false, 'error': 'Unexpected error: $e'};
    }
  }

  // Backward compatible method
  Future<Map<String, dynamic>> uploadImage(File imageFile) async {
    return uploadAndExtractText(imageFile);
  }

  Future<Map<String, dynamic>> _uploadImage(File imageFile) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
      String? mimeType = lookupMimeType(imageFile.path);

      request.files.add(await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
        contentType: MediaType.parse(mimeType ?? 'image/jpeg'),
      ));

      var response = await request.send();
      final responseData = await response.stream.bytesToString();

      return {
        'success': response.statusCode == 200,
        'error': response.statusCode != 200
            ? 'Upload failed (${response.statusCode}): $responseData'
            : null,
      };
    } catch (e) {
      return {'success': false, 'error': 'Upload error: $e'};
    }
  }

  Future<Map<String, dynamic>> _extractTextFromImage(File imageFile) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(extractTextUrl));
      String? mimeType = lookupMimeType(imageFile.path);

      request.files.add(await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
        contentType: MediaType.parse(mimeType ?? 'image/jpeg'),
      ));

      var response = await request.send();
      final responseData = await response.stream.bytesToString();

      if (response.statusCode != 200) {
        return {
          'success': false,
          'error': 'Extraction failed (${response.statusCode}): $responseData'
        };
      }

      final jsonResponse = json.decode(responseData);
      final rawText = jsonResponse['extracted_text'] ?? responseData;

      return {
        'success': true,
        'text': rawText.toString(),
        'formattedText': _formatExtractedText(rawText.toString()),
        'error': null,
      };
    } catch (e) {
      return {'success': false, 'error': 'Extraction error: $e'};
    }
  }

  String _formatExtractedText(String rawText) {
    try {
      // Try to parse as JSON
      if (rawText.trim().startsWith('{')) {
        final jsonData = json.decode(rawText);
        return '''
# ${jsonData['Title'] ?? 'Extracted Event'}

**Date**: ${jsonData['Event Date'] ?? 'N/A'}
**Time**: ${jsonData['Event Time'] ?? 'N/A'}
**Location**: ${jsonData['Location'] ?? 'N/A'}
**Host**: ${jsonData['Hosted Department'] ?? 'N/A'}

${jsonData['details'] ?? ''}
''';
      }

      // Format as markdown
      return '''
# Extracted Text

${rawText.split('\n').map((line) => line.isEmpty ? '---' : '• $line').join('\n')}
''';
    } catch (e) {
      return rawText;
    }
  }

  Future<List<Map<String, String>>> fetchEvents() async {
    try {
      var response = await http.get(Uri.parse(fetchEventsUrl));
      if (response.statusCode == 200) {
        List<dynamic> events = json.decode(response.body);
        return events.map((event) {
          return {
            "date": event["date"].toString(),
            "type": event["type"].toString(),
            "title": event["title"].toString(),
            "details": event["details"].toString(),
          };
        }).toList();
      }
      return [];
    } catch (e) {
      print("Error fetching events: $e");
      return [];
    }
  }
}