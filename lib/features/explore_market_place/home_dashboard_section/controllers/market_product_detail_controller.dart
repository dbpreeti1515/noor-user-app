import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarketProductDetailController extends GetxController {
  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;

  List<String> productImages = [
    'https://m.media-amazon.com/images/I/515qQKNe9RL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/31hej-cMDfL._AC_SS250_.jpg',
    'https://m.media-amazon.com/images/I/41Ay-NC-9OL.jpg',
  ];

  void onPageChanged(int index) {
    currentIndex.value = index;
  }
}
