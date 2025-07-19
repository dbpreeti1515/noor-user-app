import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/widgets/filter_product_card.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

void searchBottomSheet(BuildContext context) {
  var mq = MediaQuery.of(context).size;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(mq.width * .05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  SizedBox(height: mq.width * .1),
                  Row(
                    children: [
                      SvgPicture.asset(AppSvg.backIcon),
                      SizedBox(width: mq.width * .025),
                      Expanded(
                        child: CustomTextField(
                          autofocus: true,
                          textFieldColor: AppColor.textFieldColor4,
                          textFieldHeight: mq.height * .07,
                          cursorWidth: 1,
                          cursorColor: AppColor.grey,
                          cursorHeight: mq.width * .05,
                          hintText: 'Find the best deals on home essentials',
                          hintSize: mq.width * .032,
                          hintWeight: FontWeight.w600,
                          hintTextColor: AppColor.borderColor,
                          borderRadius: mq.width * .02,
                          prefixIcon: SizedBox(
                            height: mq.height * .055,
                            width: mq.width * .055,
                            child: SvgPicture.asset(
                              AppSvg.searchIcon,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                          suffixIcon: SizedBox(
                            height: mq.height * .055,
                            width: mq.width * .055,
                            child: SvgPicture.asset(
                              AppSvg.filter,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2, // 2 columns
                    childAspectRatio: mq.width * .2 / (mq.width * .3),
                    crossAxisSpacing: mq.width * 0.04,
                    mainAxisSpacing: mq.width * 0.04,
                    children: [
                      FilterProductCard(
                        imageUrl:
                            'https://www.pngfind.com/pngs/m/58-585296_silver-spark-plugs-car-spark-plug-hd-png.png',
                        productName: "SN HC Tech Engine Oil for Bikes (1 L)",
                        price: "\$100.7",
                        onTap: () {},
                      ),
                      FilterProductCard(
                        imageUrl:
                            "https://www.vhv.rs/dpng/d/587-5874051_motor-oil-png-high-quality-image-car-oil.png",
                        productName: "SN HC Tech Engine Oil for Bikes (1 L)",
                        price: "\$100.7",
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
