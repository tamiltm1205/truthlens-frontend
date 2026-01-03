
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:truthlensfrontend/utils/app_theme.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isAnalyzing = false;
  String _source = 'WhatsApp';
  final List<String> _sources = ['WhatsApp', 'Instagram', 'Facebook', 'AI Generated', 'Other'];

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  void _analyzeImage() async {
    if (_selectedImage == null) return;

    setState(() => _isAnalyzing = true);

    // Simulate analysis
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() => _isAnalyzing = false);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppTheme.surfaceColor,
          title: Text('Analysis Complete', style: TextStyle(color: Colors.black)),
          content: Text('This image appears to be 85% likely to be REAL.', style: TextStyle(color: Colors.white70)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Photo Verification', style: GoogleFonts.outfit()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Upload an image to check for manipulation.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // Source Selection
            DropdownButtonFormField<String>(
              initialValue: _source,
              dropdownColor: AppTheme.surfaceColor,
              items: _sources.map((s) => DropdownMenuItem(value: s, child: Text(s, style: TextStyle(color: Colors.white)))).toList(),
              onChanged: (val) => setState(() => _source = val!),
              decoration: const InputDecoration(
                labelText: 'Image Source',
                prefixIcon: Icon(Icons.source),
              ),
            ),
            const SizedBox(height: 30),

            // Image Preview Area
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.2), style: BorderStyle.solid),
                ),
                child: _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.file(_selectedImage!, fit: BoxFit.cover),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_photo_alternate_outlined, size: 80, color: Colors.white.withValues(alpha: 0.5)),
                          const SizedBox(height: 10),
                          Text('Tap to select from Gallery', style: TextStyle(color: Colors.white.withValues(alpha: 0.5))),
                        ],
                      ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            if (_selectedImage != null)
              ElevatedButton.icon(
                onPressed: _isAnalyzing ? null : _analyzeImage,
                icon: _isAnalyzing ? Container() : const Icon(Icons.analytics_outlined),
                label: _isAnalyzing 
                    ? const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Analyzing... '), SizedBox(width: 10, height: 10, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))]) 
                    : const Text('Analyze Image'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
