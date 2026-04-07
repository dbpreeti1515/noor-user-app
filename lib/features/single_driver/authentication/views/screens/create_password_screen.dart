import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/single_driver/authentication/controller/create_password_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CreatePasswordScreen extends StatefulWidget {
  final String phoneNumber;
  const CreatePasswordScreen({super.key, required this.phoneNumber});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final CreatePasswordController controller = Get.put(
    CreatePasswordController(),
  );

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(80),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                textAlign: TextAlign.center,
                text: L10n.tr.sd_createPassword,
                fontWeight: FontWeight.w700,
                color: AppColor.primaryColor2,
                fontSize: sizer.w(25.8),
              ),
              SizedBox(height: sizer.h(9.32)),
              MyMontserratText(
                textAlign: TextAlign.start,
                text: L10n.tr.sd_createPasswordDesc,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
                maxLines: 5,
                fontSize: sizer.w(13.33),
              ),
              SizedBox(height: sizer.h(18.64)),
              Obx(
                () => CustomTextField(
                  controller: controller.newPasswordController,
                  hintText: L10n.tr.sd_createNewPassword,
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: controller.isObscure.value,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.lock,
                    height: sizer.h(27.96), // 932 * 0.03
                    width: sizer.w(4.3), // 430 * 0.01
                    fit: BoxFit.scaleDown,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: controller.togglePasswordVisibility,
                    child: Padding(
                      padding: EdgeInsets.only(right: sizer.w(20)),
                      child: SvgPicture.asset(
                        controller.isObscure.value
                            ? AppSvg.eyeClose
                            : AppSvg.eyeOpen,
                        width: sizer.w(22),
                      ),
                    ),
                  ),
                  borderRadius: sizer.w(12.9), // 430 * 0.03
                  validator: (value) => Validator.validatePassword(value),
                ),
              ),
              SizedBox(height: sizer.h(18.64)),
              Obx(
                () => CustomTextField(
                  controller: controller.confirmPasswordController,
                  hintText: L10n.tr.sd_enterYourPassword,
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: controller.isObscureConfirm.value,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.lock,
                    height: sizer.h(27.96), // 932 * 0.03
                    width: sizer.w(4.3), // 430 * 0.01
                    fit: BoxFit.scaleDown,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: controller.toggleConfirmPasswordVisibility,
                    child: Padding(
                      padding: EdgeInsets.only(right: sizer.w(20)),
                      child: SvgPicture.asset(
                        controller.isObscureConfirm.value
                            ? AppSvg.eyeClose
                            : AppSvg.eyeOpen,
                        width: sizer.w(22),
                      ),
                    ),
                  ),
                  fillColor: Colors.white,
                  borderRadius: sizer.w(12.9), // 430 * 0.03
                  validator:
                      (value) => Validator.validateConfirmPassword(
                        value: value,
                        valController: controller.newPasswordController.text,
                      ),
                ),
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(16),
            vertical: sizer.h(16),
          ),
          child: ReusableButton(
            onTap: () async {
              if (_formKey.currentState!.validate()) {
                bool success = await controller.resetPassword(
                  context,
                  widget.phoneNumber,
                );
                if (context.mounted && success) {
                  context.goNamed(AppRoutes.sdLogin);
                }
              }
            },
            text: L10n.tr.sd_createPassword,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
            borderRadius: sizer.w(10.0),
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
