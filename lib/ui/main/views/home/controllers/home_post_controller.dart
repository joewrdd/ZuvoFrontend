import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:zuvo/utils/constants/images.dart';

class HomePostController extends GetxController {
  static HomePostController get instance => Get.find();

  final List<String> postImages = const [
    ConstantImages.postDemo1,
    ConstantImages.postDemo2,
    ConstantImages.postDemo3,
    ConstantImages.postDemo4,
    ConstantImages.postDemo5,
    ConstantImages.postDemo6,
    ConstantImages.postDemo7,
    ConstantImages.postDemo8,
    ConstantImages.postDemo9,
  ];

  var currentCarouselIndex = 0.obs;
  late CarouselSliderController carouselController;

  @override
  void onInit() {
    super.onInit();
    carouselController = CarouselSliderController();
  }

  void updateCarouselIndex(int index) {
    currentCarouselIndex.value = index;
  }

  void nextSlide() {
    carouselController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  void previousSlide() {
    carouselController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  void nextImage() {
    if (currentCarouselIndex.value < postImages.length - 1) {
      carouselController.animateToPage(currentCarouselIndex.value + 1);
    }
  }

  void previousImage() {
    if (currentCarouselIndex.value > 0) {
      carouselController.animateToPage(currentCarouselIndex.value - 1);
    }
  }
}
