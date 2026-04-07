import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/features/common/profile_section/repository/profile_repo.dart';

// Controller managing CMS content like privacy policy, terms, and refund policy
class CommonCmsController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ProfileRepo _profileRepo = ProfileRepo();

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  final RxString cmsPrivacyPolicyData = ''.obs;
  final RxString cmsTermsAndConditionData = ''.obs;
  final RxString cmsRefundPolicyData = ''.obs;

  //------------------------------------------api call functions--------------------------
  Future<void> loadPrivacyPolicy() async {
    isLoading.value = true;
    try {
      final response = await _profileRepo.getCmsContent(
        ApiParams.key.privacyPolicySlug,
      );

      ApiResponseHandler.handleResponse(
        response: response,
        successSnackbarHide: true,
        shouldShowSnackbar: false,
        onSuccess: (message, res) {
          debugPrint("CMS Privacy Policy Data Recieved");
          dynamic data = res.data;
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
    } catch (e) {
      debugPrint("API Error: loadPrivacyPolicy | $e");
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
        shouldShowSnackbar: false,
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
    } catch (e) {
      debugPrint("API Error: loadTermAndCondition | $e");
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
    } catch (e) {
      debugPrint("API Error: loadRefundPolicy | $e");
      cmsRefundPolicyData.value = '';
    } finally {
      isLoading.value = false;
    }
  }
}
