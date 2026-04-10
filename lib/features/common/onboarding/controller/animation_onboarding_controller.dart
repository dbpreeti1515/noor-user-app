import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class AnimationOnboardingController extends GetxController {
  late VideoPlayerController videoController;
  final RxBool isInitialized = false.obs;
  final RxString role = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initializeVideo();
  }

  Future<void> initializeVideo() async {
    videoController = VideoPlayerController.asset(
      'assets/lotties/onboarding.mp4',
    );
    try {
      await videoController.initialize();
      videoController.setLooping(true);
      videoController.play();
      isInitialized.value = true;
    } catch (e) {
      debugPrint("Error initializing video: $e");
    }
  }

  @override
  void onClose() {
    videoController.dispose();
    super.onClose();
  }
}
