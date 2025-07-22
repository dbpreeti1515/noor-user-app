import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/seller_reg1_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textbutton.dart';
import 'package:seer_app/utils/components/dateFormater/date_formet.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration1Screen extends StatelessWidget {
  SellerRegistration1Screen({super.key});
  final SellerReg1Controller controller = Get.put(SellerReg1Controller());
  final _formKey = GlobalKey<FormState>();
  // final TextEditingController _dobController = TextEditingController();

  // Future<void> _selectDate(BuildContext context) async {
  //   DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime(2000, 1, 1),
  //     firstDate: DateTime(1900),
  //     lastDate: DateTime.now(),
  //   );
  //   if (picked != null) {
  //     _dobController.text =
  //         "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: 'Seller registration',
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.03),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: MyMontserratText(
                  text: "Basic Information",
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
              ),
              SizedBox(height: height * 0.03),
              GestureDetector(
                onTap: () {
                  controller.pickImage();
                },
                child: Center(
                  child: Stack(
                    children: [
                      Obx(
                        () => CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage:
                              controller.pickedImage.value != null
                                  ? FileImage(controller.pickedImage.value!)
                                  : null,
                          child:
                              controller.pickedImage.value == null
                                  ? SvgPicture.asset(
                                    AppSvg.noProfile,
                                    fit: BoxFit.cover,
                                  )
                                  : null,
                        ),
                      ),
                      Positioned(
                        right: width * 0.02,
                        bottom: height * 0.01,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColor.primaryColor2,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: SvgPicture.asset(
                              AppSvg.profilePencil,
                              height: height * 0.017,
                              width: width * 0.017,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.00,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.03),
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: AppStrings.fullname,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                        fontSize: width * 0.040,
                      ),

                      CustomTextField(
                        controller: controller.nameController,
                        hintText: "Enter your name",
                        keyboardType: TextInputType.name,

                        // isPassword: controller.isObscure.value,
                        fillColor: Colors.white,
                        // validator: Validator.validateFullName,
                      ),

                      SizedBox(height: height * 0.001),
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: "Contact Phone Number",
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                        fontSize: width * 0.040,
                      ),
                      CustomTextField(
                        controller: controller.phoneController,
                        hintText: "Enter Contact Phone Number",
                        keyboardType: TextInputType.phone,

                        // isPassword: controller.isObscure.value,
                        fillColor: Colors.white,
                        // validator: Validator.validateContactNo,
                      ),

                      SizedBox(height: height * 0.001),
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: AppStrings.email,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                        fontSize: width * 0.040,
                      ),
                      CustomTextField(
                        controller: controller.emailController,
                        hintText: "Enter your email",
                        keyboardType: TextInputType.emailAddress,
                        fillColor: Colors.white,
                        // validator: Validator.validateEmail,
                      ),

                      // SizedBox(height: height * 0.03)
                      MyMontserratText(
                        text: "Date of Birth",
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                      ),
                      DateInputField(
                        hintText: 'DD-MM-YYYY',
                        title: 'DOB',
                        controller: controller.dateController,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),
          child: ReusableButton(
            borderRadius: 6,
            onTap: () {
              controller.dateController.textEditingController.clear();
              context.pushNamed(RouteConstants.sellerregistration2);
            },
            height: height * 0.06,
            width: width,
            text: "Next",
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}

class CustomDateField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? labelText;
  final VoidCallback onTap;
  final double? borderRadius;
  final Color? fillColor;
  final Color? textFieldColor;

  const CustomDateField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onTap,
    this.labelText,
    this.borderRadius,
    this.fillColor,
    this.textFieldColor,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      hintText: hintText,
      labalText: labelText,
      readOnly: true,
      onTap: onTap,
      borderRadius: borderRadius,
      fillColor: fillColor,
      textFieldColor: textFieldColor,
      suffixIcon: Icon(Icons.calendar_today_outlined, color: Colors.grey[600]),
    );
  }
}
