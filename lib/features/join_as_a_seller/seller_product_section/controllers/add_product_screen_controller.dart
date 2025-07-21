import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProductScreenController extends GetxController {
  @override
  void dispose() {
    productNameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  //------------------------------controller----------------
  final productNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final categoryController = TextEditingController();
  final List<String> categoryOptions = [
    'Engine Component',
    'Braking System',
    'Suspension and Steering',
  ];

  final RxString selectedCategory = ''.obs;
}
