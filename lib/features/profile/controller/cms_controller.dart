import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';

class CmsController extends GetxController {
  final ProfileRepo _profileRepo = ProfileRepo();

  // ********************** Rx Variables **********************
  RxBool isLoading = false.obs;
  RxString cmsPrivacyPolicyData = ''.obs;
  RxString cmsTermsAndConditionData = ''.obs;
  RxString cmsRefundPolicyData = ''.obs;

  // ********************** Load Method **********************
  Future<void> loadPrivacyPolicy() async {
    isLoading.value = true;
    try {
      final response = await _profileRepo.getCmsContent(
        ApiParams.key.privacyPolicySlug,
      );

      ApiResponseHandler.handleResponse(
        response: response,
        successSnackbarHide: true,
        shouldShowSnackbar:
            false, // Hide error snackbars on load, managed in UI via retry
        onSuccess: (message, res) {
          dynamic data = res.data;
          log(data.toString());
          if (data is Map && data.containsKey('content')) {
            cmsPrivacyPolicyData.value = data['content'] ?? '';
          } else {
            cmsPrivacyPolicyData.value = '';
          }
        },
        onError: (message, res) {
          cmsPrivacyPolicyData.value = '';
        },
      );
    } catch (e, stackTrace) {
      log("Error loading privacy policy: $e $stackTrace");
      cmsPrivacyPolicyData.value = '';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadTermAndCondition() async {
    isLoading.value = true;
    try {
      final response = await _profileRepo.getCmsContent(
        ApiParams.key.termsAndConditionsSlug,
      );

      ApiResponseHandler.handleResponse(
        response: response,
        successSnackbarHide: true,
        shouldShowSnackbar:
            false, // Hide error snackbars on load, managed in UI via retry
        onSuccess: (message, res) {
          dynamic data = res.data;
          if (data is Map && data.containsKey('content')) {
            cmsTermsAndConditionData.value = data['content'] ?? '';
          } else {
            cmsTermsAndConditionData.value = '';
          }
        },
        onError: (message, res) {
          cmsTermsAndConditionData.value = '';
        },
      );
    } catch (e, stackTrace) {
      log("Error loading term and condition: $e $stackTrace");
      cmsTermsAndConditionData.value = '';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadRefundPolicy() async {
    isLoading.value = true;
    try {
      final response = await _profileRepo.getCmsContent(
        ApiParams.key.refundPolicySlug,
      );

      ApiResponseHandler.handleResponse(
        response: response,
        successSnackbarHide: true,
        shouldShowSnackbar: false,
        onSuccess: (message, res) {
          dynamic data = res.data;
          if (data is Map && data.containsKey('content')) {
            cmsRefundPolicyData.value = data['content'] ?? '';
          } else {
            cmsRefundPolicyData.value = '';
          }
        },
        onError: (message, res) {
          cmsRefundPolicyData.value = '';
        },
      );
    } catch (e, stackTrace) {
      log("Error loading refund policy: $e $stackTrace");
      cmsRefundPolicyData.value = '';
    } finally {
      isLoading.value = false;
    }
  }
}
