import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/profile_section/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

// Controller managing app-wide language settings and localization
class CommonLanguageController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ProfileRepo _profileRepo = ProfileRepo();
  final UserPreferences _userPreferences = UserPreferences();
  late final GetStorage storage;
  final List<String> languages = const ['English', 'Arabic', 'Urdu'];
  final List<String> languageCodes = const ['en', 'ar', 'ur'];

  CommonLanguageController({GetStorage? storage}) {
    this.storage = storage ?? GetStorage();
  }

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  final RxInt selectedLanguageIndex = 0.obs;
  final RxString selectedLanguage = ''.obs;
  final Rx<Locale> appLocale = const Locale('en').obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguageSafely();
  }

  //------------------------------------------ui related methods--------------------------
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

  //------------------------------------------business logic functions--------------------
  void _loadSavedLanguageSafely() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final savedLang = storage.read('language') ?? 'en';
      final index = languageCodes.indexOf(savedLang);

      if (index != -1) {
        selectedLanguageIndex.value = index;
        selectedLanguage.value = languages[index];
        appLocale.value = Locale(savedLang);
      }
    });
  }

  //------------------------------------------api call functions--------------------------
  Future<void> updateLanguageApi(BuildContext context, int index) async {
    try {
      isLoading.value = true;
      final body = {ApiParams.key.language: languageCodes[index]};
      final response = await _profileRepo.updateLanguage(body);
      if (!context.mounted) {
        return;
      }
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
          Get.updateLocale(newLocale);
        },
      );
    } catch (e) {
      debugPrint("API Error: updateLanguageApi | $e");
    } finally {
      isLoading.value = false;
    }
  }
}
