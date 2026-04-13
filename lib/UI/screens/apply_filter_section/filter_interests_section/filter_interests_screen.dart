import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_interests_section/filter_interests_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class FilterInterestsScreen extends GetView<FilterInterestsController> {
  const FilterInterestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FilterInterestsController>(
      init: FilterInterestsController(authenticationAPIRepository: Get.find()),
      builder: (FilterInterestsController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: MediaQuery.of(context).padding.top),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      NehoCustomGlassEffectButton(
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomBaseTextWidget(
                    title: AppConstants.hopingToFindTitleText.tr,
                    fontSize: 32,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoBold,
                  ),
                ),
                Visibility(
                  visible: controller.showInterestsError.value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 16,
                    ),
                    child: CustomBaseErrorTextWidget(
                      title: AppConstants.pleaseSelectFiveOptionText.tr,
                    ),
                  ),
                ),
                Expanded(
                  child: controller.apiLoader.value
                      ? Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List<Widget>.generate(
                              controller.interestsList.length,
                              (index) {
                                String? thingsLikeModel = controller
                                    .interestsList
                                    .elementAt(index);
                                return CustomInkWell(
                                  onTap: () {
                                    if (controller.newSelectedInterests
                                        .contains(thingsLikeModel)) {
                                      controller.newSelectedInterests.remove(
                                        thingsLikeModel,
                                      );
                                    } else {
                                      if (controller
                                              .newSelectedInterests
                                              .length ==
                                          10) {
                                        return;
                                      }
                                      controller.newSelectedInterests.add(
                                        thingsLikeModel,
                                      );
                                    }
                                    if (controller.newSelectedInterests.length >
                                        4) {
                                      controller.showInterestsError.value =
                                          false;
                                      controller.update();
                                    } else {
                                      controller.showInterestsError.value =
                                          true;
                                      controller.update();
                                    }
                                  },
                                  child: Container(
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.all(
                                          Radius.circular(8),
                                        ),
                                        side: BorderSide(
                                          color:
                                              controller.newSelectedInterests
                                                  .contains(thingsLikeModel)
                                              ? customColors
                                                    .customTextFieldActiveBorderColor!
                                              : customColors
                                                    .customTextFieldBorderColor!,
                                        ),
                                      ),
                                      color:
                                          controller.newSelectedInterests
                                              .contains(thingsLikeModel)
                                          ? customColors
                                                .customTextFieldActiveFilledColor!
                                          : customColors
                                                .selectionInActiveColor!,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 16,
                                      ),
                                      child: CustomBaseTextWidget(
                                        title: thingsLikeModel.tr,
                                        titleColor:
                                            controller.newSelectedInterests
                                                .contains(thingsLikeModel)
                                            ? customColors.onBoardTitleColor
                                            : controller
                                                      .newSelectedInterests
                                                      .length !=
                                                  10
                                            ? customColors.onBoardTitleColor
                                            : customColors.onBoardDescColor,
                                        fontSize: 16,
                                        fontFamily: FontConstant.archivoMedium,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: NehoCustomButton(
                    buttonText: AppConstants.saveChanges.tr,
                    isPrimary: true,
                    loading: controller.updateProfile.value,
                    onCustomButtonTap: controller.updateProfile.value
                        ? () {}
                        : () async {
                            if (controller.showInterestsError.value) {
                            } else {
                              controller.updateProfile.value = true;
                              controller.update();
                              UserDataModel? userDataModel = await controller
                                  .authenticationAPIRepository
                                  .updateProfileModelRepo(
                                    context: context,
                                    updateProfileRequestModel: {
                                      "interests":
                                          controller.newSelectedInterests,
                                    },
                                  );
                              if (userDataModel != null) {
                                await SharedPreferenceService.saveUserDetail(
                                  userDataModelToJson(userDataModel),
                                );
                                controller.updateProfile.value = false;
                                controller.update();
                                Get.back(result: "updated");
                              } else {
                                controller.updateProfile.value = false;
                                controller.update();
                              }
                            }
                          },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
