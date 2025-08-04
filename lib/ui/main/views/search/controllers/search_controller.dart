import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSearchController extends GetxController {
  static CustomSearchController get instance => Get.find();

  late TextEditingController textController;
  late FocusNode focusNode;
  RxBool isFocused = false.obs;

  @override
  void onInit() {
    super.onInit();
    textController = TextEditingController();
    focusNode = FocusNode();

    focusNode.addListener(() {
      isFocused.value = focusNode.hasFocus;
    });
  }

  void handleCancel() {
    textController.clear();
    focusNode.unfocus();
  }

  @override
  void onClose() {
    textController.dispose();
    focusNode.dispose();
    super.onClose();
  }
}
