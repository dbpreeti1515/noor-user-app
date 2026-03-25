import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

class LanguageController extends GetxController {
  late final GetStorage storage;

  LanguageController({GetStorage? storage}) {
    this.storage = storage ?? GetStorage();
  }
  final RxBool isLoading = false.obs;

  var selectedLanguageIndex = 0.obs;
  var selectedLanguage = ''.obs;
  var appLocale = const Locale('en').obs;

  final List<String> languages = ['English', 'Arabic', 'Urdu'];
  final List<String> languageCodes = ['en', 'ar', 'ur'];

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguageSafely();
  }

  void _loadSavedLanguageSafely() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final savedLang = storage.read('language') ?? 'en';
      final index = languageCodes.indexOf(savedLang);

      if (index != -1) {
        selectedLanguageIndex.value = index;
        selectedLanguage.value = languages[index];
        appLocale.value = Locale(savedLang);

        // ✅ SAFE now
        // Get.updateLocale(appLocale.value);
      }
    });
  }

  void updateLanguageLocally(String langCode) {
    final index = languageCodes.indexOf(langCode);
    final newLocale = Locale(langCode);

    if (index != -1) {
      selectedLanguageIndex.value = index;
      selectedLanguage.value = languages[index];
    }
    appLocale.value = newLocale;

    _userPreferences.setLanguage(langCode);
    Get.updateLocale(newLocale);
  }

  // ******************* Repository *******************
  final ProfileRepo _profileRepo = ProfileRepo();
  final UserPreferences _userPreferences = UserPreferences();

  // ******************* Api call *******************
  Future<void> updateLanguageApi(BuildContext context, int index) async {
    try {
      isLoading.value = true;
      final body = {ApiParams.key.language: languageCodes[index]};
      final response = await _profileRepo.updateLanguage(body);
      if (!context.mounted) return;
      ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        shouldShowSnackbar: true,
        successSnackbarHide: false,
        onSuccess: (message, response) {
          final selectedLangCode = languageCodes[index];
          final newLocale = Locale(selectedLangCode);

          selectedLanguageIndex.value = index;
          selectedLanguage.value = languages[index];
          appLocale.value = newLocale;

          _userPreferences.setLanguage(selectedLangCode);

          // ✅ User-triggered → always safe
          Get.updateLocale(newLocale);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
