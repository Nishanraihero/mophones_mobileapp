import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:hive/hive.dart';
import '../models/iphone_ad.dart';

class SellProductScreen extends StatefulWidget {
  @override
  _SellProductScreenState createState() => _SellProductScreenState();
}

class _SellProductScreenState extends State<SellProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final modelController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  File? _imageFile;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedImage =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);

    if (pickedImage != null) {
      setState(() {
        _imageFile = File(pickedImage.path);
      });
    }
  }

  Future<String> _saveImageLocally(File image) async {
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = path.basename(image.path);
    final savedImage = await image.copy('${appDir.path}/$fileName');
    return savedImage.path;
  }

  void _submitAd() async {
    if (_formKey.currentState!.validate()) {
      String? savedImagePath;
      if (_imageFile != null) {
        savedImagePath = await _saveImageLocally(_imageFile!);
      }

      final newAd = IphoneAd(
        model: modelController.text.trim(),
        price: priceController.text.trim(),
        description: descriptionController.text.trim(),
        imagePath: savedImagePath,
      );

      final adBox = Hive.box<IphoneAd>('adsBox');
      await adBox.add(newAd);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Product submitted successfully!")),
      );

      // Clear form & image
      modelController.clear();
      priceController.clear();
      descriptionController.clear();
      setState(() {
        _imageFile = null;
      });
    }
  }

  @override
  void dispose() {
    modelController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sell iPhone")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: _imageFile == null
                    ? Container(
                        height: 200,
                        color: Colors.grey[300],
                        child: Icon(Icons.camera_alt, size: 50),
                      )
                    : Image.file(_imageFile!, height: 200, fit: BoxFit.cover),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: modelController,
                decoration: InputDecoration(labelText: "iPhone Model"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter model" : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Price (NPR)"),
                validator: (val) {
                  if (val == null || val.isEmpty) return "Enter price";
                  if (double.tryParse(val) == null) return "Enter valid number";
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: "Description"),
                maxLines: 3,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter description" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitAd,
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
