import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/common/profile_section/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/constants/enum.dart';

class CommonMyCustomerProfileScreenController extends GetxController {
  // ****************** Controllers ******************
  final currentUserController = Get.find<CurrentUserController>();

  // ****************** Text Controllers ******************
  final nameController = TextEditingController();
  final phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.SA, nsn: ''),
  );
  final emailController = TextEditingController();

  // ****************** Image Picker ******************
  XFile? pickedImage;
  var profileImagePath = ''.obs;
  String _initialName = '';
  String _initialPhoneNumber = '';
  String _initialEmail = '';
  String _initialProfileImagePath = '';

  Future<void> pickImages(ImageSource imageSource, BuildContext context) async {
    Permission permission =
        imageSource == ImageSource.camera
            ? Permission.camera
            : Permission.photos;

    PermissionStatus status = await permission.status;

    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return;
    }

    pickedImage = await ImagePicker().pickImage(source: imageSource);

    if (pickedImage != null) {
      profileImagePath.value = pickedImage!.path;
      log(pickedImage!.path.toString());
    }
  }

  // ****************** Dependencies ******************
  final ProfileRepo repo = ProfileRepo();

  bool hasProfileChanges() {
    final currentName = nameController.text.trim();
    final currentPhoneNumber = phoneController.value.international.trim();
    final currentEmail = emailController.text.trim();
    final currentProfileImagePath = profileImagePath.value.trim();

    return currentName != _initialName ||
        currentPhoneNumber != _initialPhoneNumber ||
        currentEmail != _initialEmail ||
        currentProfileImagePath != _initialProfileImagePath ||
        pickedImage != null;
  }

  // ****************** Api Calls ******************
  Future<void> updateProfile(BuildContext context) async {
    try {
      if (!hasProfileChanges()) {
        if (context.mounted) {
          AppSnackBar.showSnackbar(
            context: context,
            title: L10n.tr.noChangesDetected,
            message: L10n.tr.pleaseUpdateAtLeastOneFieldBeforeSubmitting,
            type: SnackbarType.info,
          );
        }
        return;
      }

      FullScreenLoader.show();

      final Map<String, String> data = {
        ApiParams.key.fullName:
            nameController.text.trim().capitalizeFirst.toString(),
        ApiParams.key.email: emailController.text.trim(),
        ApiParams.key.phoneNumber: phoneController.value.international,
      };

      final response = await repo.updateProfile(
        data,
        profilePicture: pickedImage,
      );

      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          response: response,
          context: context,
          onSuccess: (message, _) async {
            currentUserController.userModel.update((user) {
              if (user != null) {
                user.fullName = nameController.text.trim();
                user.email = emailController.text.trim();
                user.phoneNumber = phoneController.value.international;
                user.profilePicture = profileImagePath.value;
              }
            });
            await currentUserController.getCurrentUser();
            pickedImage = null;
            _cacheInitialValues();
            if (context.mounted) {
              context.pop();
              AppSnackBar.showSnackbar(title: message, context: context);
            }
          },
        );
      }
    } catch (e) {
      log(e.toString());
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  // ****************** LifeCycle Methods ******************
  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    ever(currentUserController.userModel, (user) {
      if (user != null && user.sId != null) {
        nameController.text = user.fullName ?? "";
        phoneController.value = PhoneNumber.parse(user.phoneNumber ?? '');
        emailController.text = user.email ?? "";
        profileImagePath.value = user.profilePicture ?? "";
        pickedImage = null;
        _cacheInitialValues();
      }
    });
  }

  void _loadUserData() {
    final currentUser = currentUserController.userModel.value;
    if (currentUser != null && currentUser.sId != null) {
      nameController.text = currentUser.fullName ?? "";
      phoneController.value = PhoneNumber.parse(currentUser.phoneNumber ?? '');
      emailController.text = currentUser.email ?? "";
      profileImagePath.value = currentUser.profilePicture ?? "";
      _cacheInitialValues();
    }
  }

  void _cacheInitialValues() {
    _initialName = nameController.text.trim();
    _initialPhoneNumber = phoneController.value.international.trim();
    _initialEmail = emailController.text.trim();
    _initialProfileImagePath = profileImagePath.value.trim();
  }

  void clearUserData() {
    nameController.clear();
    phoneController.value = PhoneNumber(isoCode: IsoCode.SA, nsn: '');
    emailController.clear();
    profileImagePath.value = '';
    pickedImage = null;
    _cacheInitialValues();
  }
}
