import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/filter_tab_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/likes_view_controller.dart';

class LikeSentTabBarWidget extends StatelessWidget {
  const LikeSentTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LikesViewController>(
      init: Get.find<LikesViewController>(),
      builder: (LikesViewController controller) {
        return SizedBox(
          width: double.infinity,
          height: 36,
          child: ListView(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            children: [
              FilterTabWidget(
                text: AppConstants.all.tr,
                index: 0,
                selectedIndex: controller.likeSentFilterTabIndex.value,
                onTabTap: () {
                  controller.likeSentFilterTabIndex.value = 0;
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => a.originalIndex!.compareTo(b.originalIndex!),
                  );
                  controller.update();
                },
              ),
              SizedBox(width: 8),
              FilterTabWidget(
                text: AppConstants.topPicksText.tr,
                index: 1,
                selectedIndex: controller.likeSentFilterTabIndex.value,
                onTabTap: () {
                  controller.likeSentFilterTabIndex.value = 1;
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => a.originalIndex!.compareTo(b.originalIndex!),
                  );
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => b.howManyLikeGotMatchedUser!.compareTo(
                      a.howManyLikeGotMatchedUser!,
                    ),
                  );
                  controller.update();
                },
              ),
              SizedBox(width: 8),
              FilterTabWidget(
                text: AppConstants.nearByText.tr,
                index: 2,
                selectedIndex: controller.likeSentFilterTabIndex.value,
                onTabTap: () {
                  controller.likeSentFilterTabIndex.value = 2;
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => a.originalIndex!.compareTo(b.originalIndex!),
                  );
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => a.distanceKm!.compareTo(b.distanceKm!),
                  );
                  controller.update();
                },
              ),
              SizedBox(width: 8),
              FilterTabWidget(
                text: AppConstants.photoVerifiedText.tr,
                index: 3,
                selectedIndex: controller.likeSentFilterTabIndex.value,
                onTabTap: () {
                  controller.likeSentFilterTabIndex.value = 3;
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => a.originalIndex!.compareTo(b.originalIndex!),
                  );
                  controller.update();
                  controller.originalYouLikeUserModelList.sort(
                    (a, b) => a.isPhotoVerified! == b.isPhotoVerified
                        ? 0
                        : (a.isPhotoVerified! ? -1 : 1),
                  );
                  controller.update();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
