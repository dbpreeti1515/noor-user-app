import 'dart:developer';
import 'package:get/get.dart';

class CmsController extends GetxController {
  // ********************** Rx Variables **********************
  RxBool isLoading = false.obs;
  RxString cmsPrivacyPolicyData = ''.obs;
  RxString cmsTermsAndConditionData = ''.obs;

  // ********************** Life Cycle Methods **********************
  @override
  void onInit() {
    super.onInit();
    loadPrivacyPolicy();
    loadTermAndCondition();
  }

  // ********************** Load Method **********************
  Future<void> loadPrivacyPolicy() async {
    final data = await privacyPolicy(isLoading);

    if (data != null) {
      cmsPrivacyPolicyData.value = data;
    }
  }

  Future<void> loadTermAndCondition() async {
    final data = await termAndCondition(isLoading);

    if (data != null) {
      cmsTermsAndConditionData.value = data;
    }
  }

  // ********************** Static API Method **********************
  static Future<String?> privacyPolicy(RxBool isLoading) async {
    isLoading.value = true;

    try {
      // simulate API delay
      await Future.delayed(const Duration(seconds: 2));

      String htmlData = """
      <h2 style="text-align:center;">Privacy Policy</h2>
      <p style="text-align:center;">
      This is the privacy policy content of the application.
      </p>
      <p style="text-align:center;">
      Your data is secure and protected.
      </p>
      """;

      return htmlData;
    } catch (e, stackTrace) {
      log("Error: $e $stackTrace");
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  static Future<String?> termAndCondition(RxBool isLoading) async {
    isLoading.value = true;

    try {
      // simulate API delay
      await Future.delayed(const Duration(seconds: 2));

      String htmlData = """
      <h2 style="text-align:center;">Term and Condition</h2>
      <p style="text-align:center;">
      This is the Term & condition of the application.
      </p>
      <p style="text-align:center;">
      Your data is secure and protected.
      </p>
      """;

      return htmlData;
    } catch (e, stackTrace) {
      log("Error: $e $stackTrace");
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}
