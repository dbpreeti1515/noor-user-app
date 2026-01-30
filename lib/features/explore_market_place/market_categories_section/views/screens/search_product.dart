import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/widgets/filter_product_card.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SearchProduct extends StatelessWidget {
  const SearchProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(sizer.w(21)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(height: sizer.w(43)),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: SvgPicture.asset(AppSvg.backIcon),
                  ),
                  SizedBox(width: sizer.w(11)),
                  Expanded(
                    child: CustomTextField(
                      autofocus: true,
                      textFieldColor: AppColor.textFieldColor4,
                      cursorWidth: 1,
                      cursorColor: AppColor.grey,
                      cursorHeight: sizer.w(21),
                      hintText: L10n.tr.findTheBestDeals,
                      hintSize: sizer.w(14),
                      hintWeight: FontWeight.w600,
                      hintTextColor: AppColor.borderColor,
                      borderRadius: sizer.w(9),
                      prefixIcon: SvgPicture.asset(
                        AppSvg.searchIcon,
                        fit: BoxFit.scaleDown,
                      ),
                      suffixIcon: SvgPicture.asset(
                        AppSvg.filter,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: sizer.h(15)),
              GridView.count(
                
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: sizer.w(86) / sizer.w(129),
                crossAxisSpacing: sizer.w(17),
                mainAxisSpacing: sizer.w(17),
                padding: EdgeInsets.symmetric(vertical: sizer.w(21)),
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
    );
  }
}
