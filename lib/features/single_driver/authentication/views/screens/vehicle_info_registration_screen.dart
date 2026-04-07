import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/authentication/controller/vehicle_info_controller.dart';
import 'package:seer_app/features/single_driver/authentication/views/widgets/vehicle_info_widget.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class VehicleInfoRegistrationScreen extends StatefulWidget {
  const VehicleInfoRegistrationScreen({super.key});

  @override
  State<VehicleInfoRegistrationScreen> createState() =>
      _VehicleInfoRegistrationScreenState();
}

class _VehicleInfoRegistrationScreenState
    extends State<VehicleInfoRegistrationScreen> {
  final VehicleInfoController vehicleController = Get.put(
    VehicleInfoController(),
  );
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    AppSizer sizer = AppSizer(context);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColor.primaryColor2),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(12)),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(20)),
              MyMontserratText(
                text: L10n.tr.sd_vehicleInformation,
                fontSize: sizer.w(25.8),
                fontWeight: FontWeight.w700,
                color: AppColor.primaryColor2,
              ),
              SizedBox(height: sizer.h(9.32)),
              MyMontserratText(
                text: L10n.tr.sd_pleaseProvideVehicleDetails,
                fontSize: sizer.w(15.05),
                maxLines: 5,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(27.96)),

              VehicleInfoWidget(controller: vehicleController, sizer: sizer),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(16.5),
          vertical: sizer.h(20),
        ),
        child: SafeArea(
          child: ReusableButton(
            onTap: () {
              // if (_formKey.currentState!.validate()) {
              //   context.pushNamed(RouteConstants.enableLocation);
              // }

              context.pushNamed(AppRoutes.enableLocation);
            },
            text: L10n.tr.sd_next,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
