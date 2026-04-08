import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/views/widgets/product_view_listtile.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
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
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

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
    _refreshController.dispose();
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
          final result = await context.pushNamed(RouteConstants.addProduct);
          if (result != null) {
            bool success = await controller.onRefresh();
            if (success) {
              _refreshController.refreshCompleted();
            } else {
              _refreshController.refreshFailed();
            }
          }
        },
        child: Icon(Icons.add, size: sizer.w(34)),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildShimmer(
            sizer,
          ).animate().fade(delay: 100.ms).slideX(begin: 0.1);
        }
        if (controller.productList.isEmpty) {
          return SmartRefresher(
            onRefresh: () async {
              bool success = await controller.onRefresh();
              if (success) {
                _refreshController.refreshCompleted();
              } else {
                _refreshController.refreshFailed();
              }
            },
            controller: _refreshController,
            enablePullDown: true,
            enablePullUp: false,
            header: CustomHeader(
              height: 90,
              builder: (_, __) {
                return Center(
                  child: Lottie.asset(AppJson.refreshTruck, height: 70),
                );
              },
            ),
            child: Stack(children: [ListView(), _buildEmptyState(sizer)]),
          );
        }
        return SmartRefresher(
          controller: _refreshController,
          onRefresh: () async {
            bool success = await controller.onRefresh();
            if (success) {
              _refreshController.refreshCompleted();
            } else {
              _refreshController.refreshFailed();
            }
          },
          enablePullDown: true,
          enablePullUp: false,
          header: CustomHeader(
            height: 90,
            builder: (_, __) {
              return Center(
                child: Lottie.asset(AppJson.refreshTruck, height: 70),
              );
            },
          ),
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
              return ProductViewListtile(
                product: product,
              ).animate().fade(delay: 100.ms).slideX(begin: 0.1);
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
