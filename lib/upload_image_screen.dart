import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'upload_service.dart';

class UploadImageScreen extends StatefulWidget {
  @override
  _UploadImageScreenState createState() => _UploadImageScreenState();
}

class _UploadImageScreenState extends State<UploadImageScreen> {
  File? _image;
  bool _isUploading = false;
  String? _extractedText; // New variable to store extracted text
  final UploadService _uploadService = UploadService();

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _extractedText = null; // Clear previous text when new image is selected
      });
    }
  }

  Future<void> _uploadImage() async {
    if (_image == null) return;

    setState(() {
      _isUploading = true;
    });

    try {
      final result = await _uploadService.uploadAndExtractText(_image!);

      if (result['success'] == true) {
        setState(() {
          _extractedText = result['formattedText'] ?? result['text'];
        });
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("✅ Image Uploaded Successfully!"))
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("❌ Error: ${result['error']}"))
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Upload Failed: $e"))
      );
    }

    setState(() {
      _isUploading = false;
    });
  }

  void _showExtractedText() {
    if (_extractedText == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Extracted Text"),
        content: SingleChildScrollView(
          child: Text(_extractedText!),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Upload Image')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _image != null
              ? Image.file(_image!, height: 200, width: 200, fit: BoxFit.cover)
              : Text("No Image Selected"),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _pickImage,
            child: Text("Pick Image"),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: _image == null || _isUploading ? null : _uploadImage,
            child: _isUploading
                ? CircularProgressIndicator(color: Colors.white)
                : Text("Upload Image"),
          ),
          SizedBox(height: 10),
          if (_extractedText != null) ...[
            ElevatedButton(
              onPressed: _showExtractedText,
              child: Text("Show Extracted Text"),
            ),
          ],
        ],
      ),
    );
  }
}