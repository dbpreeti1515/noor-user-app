import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/profile_section/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

// Controller managing the help and support submission flow
class CommonHelpSupportController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ProfileRepo repo = ProfileRepo();
  final TextEditingController messageController = TextEditingController();

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  //------------------------------------------api call functions--------------------------
  Future<void> submitHelpSupport(BuildContext context) async {
    try {
      FullScreenLoader.show();
      final Map<String, String> data = {
        ApiParams.key.message: messageController.text,
      };
      final response = await repo.helpSupport(data);
      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          response: response,
          context: context,
          onSuccess: (message, _) {
            context.pop();
            messageController.clear();
          },
        );
      }
    } catch (e) {
      debugPrint("API Error: submitHelpSupport | $e");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}
