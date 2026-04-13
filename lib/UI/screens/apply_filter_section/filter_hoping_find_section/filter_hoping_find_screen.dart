import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_hoping_find_section/filter_hoping_find_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class FilterHopingFindScreen extends GetView<FilterHopingFindController> {
  const FilterHopingFindScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FilterHopingFindController>(
      init: FilterHopingFindController(authenticationAPIRepository: Get.find()),
      builder: (FilterHopingFindController controller) {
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
                          controller.newSelectedHopingFind.refresh();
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
                  visible: controller.showHopingFindError.value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 16,
                    ),
                    child: CustomBaseErrorTextWidget(
                      title: AppConstants.pleaseSelectOptionText.tr,
                    ),
                  ),
                ),
                Expanded(
                  child: controller.apiLoader.value
                      ? Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: List<Widget>.generate(
                              controller.hopingFindModelList.length,
                              (index) {
                                String likeToMeetModel = controller
                                    .hopingFindModelList
                                    .elementAt(index);

                                return CustomInkWell(
                                  onTap: () {
                                    if (controller.newSelectedHopingFind
                                        .contains(likeToMeetModel)) {
                                      controller.newSelectedHopingFind.remove(
                                        likeToMeetModel,
                                      );
                                    } else {
                                      controller.newSelectedHopingFind.add(
                                        likeToMeetModel,
                                      );
                                    }
                                    if (controller
                                        .newSelectedHopingFind
                                        .isNotEmpty) {
                                      controller.showHopingFindError.value =
                                          false;
                                      controller.update();
                                    } else {
                                      controller.showHopingFindError.value =
                                          true;
                                      controller.update();
                                    }
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 8),
                                    height: 56,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.all(
                                          Radius.circular(16.0),
                                        ),
                                        side: BorderSide(
                                          color:
                                              controller.newSelectedHopingFind
                                                  .contains(likeToMeetModel)
                                              ? customColors
                                                    .customTextFieldActiveBorderColor!
                                              : customColors
                                                    .customTextFieldBorderColor!,
                                        ),
                                      ),
                                      color:
                                          controller.newSelectedHopingFind
                                              .contains(likeToMeetModel)
                                          ? customColors
                                                .customTextFieldActiveFilledColor!
                                          : customColors
                                                .selectionInActiveColor!,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0,
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: CustomBaseTextWidget(
                                              title: likeToMeetModel.tr,
                                              titleColor:
                                                  controller
                                                      .newSelectedHopingFind
                                                      .contains(likeToMeetModel)
                                                  ? customColors
                                                        .onBoardTitleColor
                                                  : customColors
                                                        .onBoardDescColor,
                                              fontSize: 16,
                                              fontFamily:
                                                  FontConstant.archivoRegular,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Container(
                                            width: 20,
                                            height: 20,
                                            decoration: ShapeDecoration(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.all(
                                                      Radius.circular(4.0),
                                                    ),
                                                side: BorderSide(
                                                  color:
                                                      controller
                                                          .newSelectedHopingFind
                                                          .contains(
                                                            likeToMeetModel,
                                                          )
                                                      ? customColors
                                                            .onBoardTitleColor!
                                                      : customColors
                                                            .customTextFieldBorderColor!,
                                                ),
                                              ),
                                              color:
                                                  controller
                                                      .newSelectedHopingFind
                                                      .contains(likeToMeetModel)
                                                  ? customColors
                                                        .onBoardTitleColor!
                                                  : Colors.transparent,
                                            ),
                                            child:
                                                controller.newSelectedHopingFind
                                                    .contains(likeToMeetModel)
                                                ? Icon(
                                                    Icons.check,
                                                    color: customColors
                                                        .primaryButtonTextColor,
                                                    size: 16,
                                                  )
                                                : Container(),
                                          ),
                                        ],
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
                            if (controller.showHopingFindError.value) {
                            } else {
                              controller.updateProfile.value = true;
                              controller.update();

                              AppConstants.advanceFilterRequestModel.relationshipGoal = controller.newSelectedHopingFind;
                              controller.update();
                              Get.back(result: "updated");

                              /*UserDataModel? userDataModel = await controller
                                  .authenticationAPIRepository
                                  .updateProfileModelRepo(
                                    context: context,
                                    updateProfileRequestModel: {
                                      "relationship_goal":
                                          controller.newSelectedHopingFind,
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
                              }*/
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
