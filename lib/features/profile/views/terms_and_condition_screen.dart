import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/custom_app_bar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';

class TermsAndConditionScreen extends StatelessWidget {
  const TermsAndConditionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(
              title: AppStrings.termsAndCondition,
              height: height,
              width: width,
              onBack: () => context.pop(),
            ),
            SizedBox(height: height * 0.03),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
                vertical: height * 0.01,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: "Lorem ipsum dolor sit amet consectetur.",
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    SizedBox(height: height * 0.03),
                    MyMontserratText(
                      maxLines: 20,
                      text:
                          """Lorem ipsum dolor sit amet consectetur.Tell us egestas vulputate enim risus auctor. At pellentesque integer eget aliquam molestie at tincidunt et tellus. Amet nibh massa nunc felis massa urna feugiat tincidunt pellentesque. Faucibus sapien ac tristique aliquet est. Proin imperdiet sed id nullam turpis et pretium. Magnis lacinia commodo malesuada nulla pulvinar. Et condimentum aliquam vitae commodo turpis vulputate molestie. Lacus ullamcorper elementum adipiscing amet. Mi leo pharetra et nullam amet dui sed vel urna. Id ultricies leo ac mauris sagittis nec libero erat vitae. Ornare sem arcu et posuere netus.Consequat elit amet ullamcorper cras nunc elit eleifend tristique lectus. Mollis quis habitant netus et mi. Feugiat lacinia venenatis hac id eget nunc consequat. Sed non pulvinar tincidunt semper odio felis. Pellentesque adipiscing est felis consectetur sollicitudin. Enim non faucibus odio aenean. Pellentesque dictum vel gravida feugiat nec proin. Tellus felis dolor euismod quisque amet quis est consectetur. Nunc hac viverra ultrices in pharetra. Facilisis elementum et fermentum viverra fermentum dignissim nascetur risus egestas. Enim porta pretium mi ipsum morbi. Diam erat in vulputate purus amet in. Vitae mi quis amet sodales amet orci sit.Dolor dignissim tincidunt ut fermentum nisi at id vulputate aliquam. Adipiscing integer mi aenean cursus ut vitae at ultrices urna. Pretium amet amet eget non velit neque. Lacus aenean fringilla in massa. Lectus massa scelerisque porta volutpat eu vivamus. Aenean est donec sodales dictum a. Elit ipsum quam augue eget duis ut. Vel nunc consequat faucibus fermentum a feugiat hac dis ac. Orci arcu est magnis ut. Sit quis erat sed tempor.""",
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textGreyColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
