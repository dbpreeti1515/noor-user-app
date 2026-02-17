import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/views/widgets/product_view_listtile.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerProduct extends StatefulWidget {
  const SellerProduct({super.key});

  @override
  State<SellerProduct> createState() => _SellerProductState();
}

class _SellerProductState extends State<SellerProduct> {
  final SellerProductController controller = Get.put(SellerProductController());
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        controller.getProducts(isInitial: false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.myProduct, centerTitle: true),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        shape: const CircleBorder(),
        backgroundColor: AppColor.greenText,
        onPressed: () async {
          final result = await context.push<AddProductModel>(
            AppRoutes.addProduct,
          );
          if (result != null) {
            controller.onRefresh();
          }
        },
        child: Icon(Icons.add, size: sizer.w(34)),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildShimmer(sizer);
        }
        if (controller.productList.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: Stack(children: [ListView(), _buildEmptyState(sizer)]),
          );
        }
        return RefreshIndicator(
          color: AppColor.greenText,
          onRefresh: controller.onRefresh,
          child: ListView.separated(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(sizer.w(11)),
            itemCount: controller.productList.length + 1,
            separatorBuilder: (context, index) => SizedBox(height: sizer.w(11)),
            itemBuilder: (context, index) {
              if (index == controller.productList.length) {
                return controller.isMoreLoading.value
                    ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColor.greenText,
                      ),
                    )
                    : const SizedBox.shrink();
              }
              final product = controller.productList[index];
              return ProductViewListtile(product: product);
            },
          ),
        );
      }),
    );
  }

  Widget _buildShimmer(AppSizer sizer) {
    return ListView.separated(
      padding: EdgeInsets.all(sizer.w(25)),
      itemCount: 10,
      separatorBuilder: (context, index) => SizedBox(height: sizer.w(11)),
      itemBuilder:
          (context, index) => Container(
            height: sizer.w(69),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(sizer.w(11)),
            ),
          ),
    );
  }

  Widget _buildEmptyState(AppSizer sizer) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppSvg.noProduct,
            height: sizer.w(159),
            width: sizer.w(159),
          ),
          MyMontserratText(
            text: L10n.tr.noProductsAddedYet,
            color: AppColor.greenText,
            fontSize: sizer.w(16),
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: sizer.w(9)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
            child: MyMontserratText(
              text: L10n.tr.getStartedByAddingYourFirstProduct,
              color: AppColor.grey,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
