import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/micro_loaders.dart';
import 'package:zuvo/common/controllers/liquid_pull_refresh.dart';
import 'package:zuvo/ui/main/views/drawer/controllers/drawer_controller.dart';
import 'package:zuvo/ui/main/views/drawer/screens/custom_drawer.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/home_appbar.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_header.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/liked_by.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_caption.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/user_interactions.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_image_carsoul.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final refreshController = Get.put(LiquidPullRefreshController());
    final drawerController = Get.put(CustomDrawerController());

    return AdvancedDrawer(
      backdrop: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: isDark ? ConstantColors.dark : ConstantColors.light,
        ),
      ),
      controller: drawerController.advancedDrawerController,
      animationCurve: Curves.easeInOut,
      animationDuration: const Duration(milliseconds: 300),
      animateChildDecoration: true,
      rtlOpening: true,
      disabledGestures: false,
      childDecoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      drawer: const CustomDrawer(),
      child: Scaffold(
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        appBar: const HomeAppBar(),
        body: CustomMaterialIndicator(
          onRefresh: () async {},
          backgroundColor: Colors.transparent,
          indicatorBuilder: (context, controller) {
            return Padding(
              padding: const EdgeInsets.all(6.0),
              child: CircleDualDotsLoader(
                dotColor: ConstantColors.primary,
                size: 120,
                color: ConstantColors.primary,
                duration: 2000,
              ),
            );
          },
          child: SingleChildScrollView(
            controller: refreshController.scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 2,
                  child: ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      vertical: ConstantSizes.spaceBtwItemsSmall,
                    ),
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const PostHeaderWidget(),
                          const SizedBox(
                            height: ConstantSizes.spaceBtwItemsSmall,
                          ),
                          const PostImageCarousel(),
                          const SizedBox(
                            height: ConstantSizes.spaceBtwItemsSmall,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 4, right: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const UserInteractionsWidget(),
                                const SizedBox(
                                  height: ConstantSizes.spaceBtwItems / 2,
                                ),
                                const LikedByWidget(),
                                const PostCaptionWidget(),
                                Text(
                                  '21  hours  ago',
                                  style: TextStyle(
                                    fontSize: 7.5,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'SFProDisplay',
                                    letterSpacing: -0.4,
                                    color:
                                        isDark
                                            ? ConstantColors.darkerGrey
                                            : ConstantColors.primaryGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: ConstantSizes.spaceBtwItemsSmall * 2,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
