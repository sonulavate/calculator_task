import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controllers/pin_controller.dart';

class HiddenView extends StatefulWidget {
  const HiddenView({super.key});

  @override
  State<HiddenView> createState() => _HiddenViewState();
}

class _HiddenViewState extends State<HiddenView> {
  final ImagePicker _picker = ImagePicker();
  final PinController pinCtrl = Get.find<PinController>();

  List<File> _images = [];

  /// 🔑 PIN-WISE STORAGE KEY
  String get _storageKey => 'hidden_images_${pinCtrl.pin.value}';

  @override
  void initState() {
    super.initState();
    _loadSavedImages();
  }

  /// 🔁 LOAD IMAGES FOR CURRENT PIN
  Future<void> _loadSavedImages() async {
    final prefs = await SharedPreferences.getInstance();
    final paths = prefs.getStringList(_storageKey) ?? [];

    final files = paths
        .map((p) => File(p))
        .where((f) => f.existsSync())
        .toList();

    setState(() => _images = files);
  }

  /// ➕ PICK & SAVE IMAGE
  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    final dir = await getApplicationDocumentsDirectory();
    final fileName = DateTime.now().millisecondsSinceEpoch;
    final saved = await File(
      picked.path,
    ).copy('${dir.path}/${_storageKey}_$fileName.jpg');

    final prefs = await SharedPreferences.getInstance();
    final paths = prefs.getStringList(_storageKey) ?? [];
    paths.add(saved.path);
    await prefs.setStringList(_storageKey, paths);

    setState(() => _images.add(saved));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Hidden Gallery"), centerTitle: true),

      /// ➕ ADD IMAGE
      floatingActionButton: FloatingActionButton(
        onPressed: _pickImage,
        child: const Icon(Icons.add),
      ),

      body: _images.isEmpty
          ? const Center(
              child: Text(
                "No images for this PIN\nTap ➕ to add",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: _images.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.file(_images[index], fit: BoxFit.cover),
                  );
                },
              ),
            ),
    );
  }
}
