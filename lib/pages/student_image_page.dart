import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../theme/app_theme.dart';

class StudentImagePage extends StatefulWidget {
  const StudentImagePage({super.key});

  @override
  State<StudentImagePage> createState() => _StudentImagePageState();
}

class _StudentImagePageState extends State<StudentImagePage> {
  String? _imagePath;
  String? _imageSource;
  bool _expanded = false;
  final ImagePicker _picker = ImagePicker();

  String _createDataUri(XFile file, List<int> bytes) {
    final mimeType = file.mimeType ?? 'image/jpeg';
    return 'data:$mimeType;base64,${base64Encode(bytes)}';
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(source: source, imageQuality: 80);
      if (file == null) return;

      final bytes = await file.readAsBytes();
      final sourceUri = _createDataUri(file, bytes);

      setState(() {
        _imagePath = file.path;
        _imageSource = sourceUri;
        _expanded = true;
      });

      Fluttertoast.showToast(
        msg: "Image selected",
        backgroundColor: AppTheme.successColor,
        textColor: Colors.white,
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Failed to pick image",
        backgroundColor: AppTheme.errorColor,
        textColor: Colors.white,
      );
    }
  }

  void _showSourceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Choose Image Source",
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.camera_alt_rounded),
                  title: const Text('Camera'),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library_rounded),
                  title: const Text('Gallery'),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: Text('Student Image', style: GoogleFonts.poppins()),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: _expanded ? size.width * 0.35 : 0,
                color: AppTheme.surfaceColor,
                padding: const EdgeInsets.all(12),
                child: _expanded
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Image Info', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Text('Path:', style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                          const SizedBox(height: 4),
                          Text(_imagePath ?? '-', style: GoogleFonts.poppins(fontSize: 12)),
                        ],
                      )
                    : null,
              ),
              Expanded(
                child: Center(
                  child: Container(
                    width: size.width * 0.55,
                    height: size.width * 0.55,
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: AppTheme.cardShadow,
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: _imageSource == null
                                ? Container(
                                    color: AppTheme.primaryLight,
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.image_not_supported_rounded, size: 40, color: AppTheme.primaryColor),
                                          const SizedBox(height: 8),
                                          Text('No image selected', style: GoogleFonts.poppins(color: AppTheme.textSecondary)),
                                        ],
                                      ),
                                    ),
                                  )
                                : Image.network(
                                    _imageSource!,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        Positioned(
                          right: 12,
                          bottom: 12,
                          child: FloatingActionButton(
                            onPressed: _showSourceSheet,
                            mini: true,
                            backgroundColor: AppTheme.primaryColor,
                            child: const Icon(Icons.camera_alt_rounded),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
