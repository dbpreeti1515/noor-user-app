import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddProductScreenController extends GetxController {
  //------------------------------controller----------------
  final productNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();

  // -------------------Variables-------------------
  final List<String> categoryOptions = [
    'Engine Component',
    'Braking System',
    'Suspension and Steering',
  ];
  // for selected an images
  final images = <File>[].obs;

  // -------------------Methods-------------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  // ------------------- Repositories -------------------
}
