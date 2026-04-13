import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_preferred_meeting_gender_section/filter_preferred_meeting_gender_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class FilterPreferredMeetingGenderScreen
    extends GetView<FilterPreferredMeetingGenderController> {
  const FilterPreferredMeetingGenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FilterPreferredMeetingGenderController>(
      init: FilterPreferredMeetingGenderController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (FilterPreferredMeetingGenderController controller) {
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
                    title: AppConstants.preferredGenderFilterTitleText.tr,
                    fontSize: 32,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoBold,
                  ),
                ),
                Visibility(
                  visible: controller.showLikeToMeetError.value,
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
                              controller.genderList.length,
                              (index) {
                                String likeToMeetModel = controller.genderList
                                    .elementAt(index);

                                return CustomInkWell(
                                  onTap: () {
                                    if (controller.newSelectedGenders.contains(
                                      likeToMeetModel,
                                    )) {
                                      controller.newSelectedGenders.remove(
                                        likeToMeetModel,
                                      );
                                    } else {
                                      controller.newSelectedGenders.add(
                                        likeToMeetModel,
                                      );
                                    }
                                    if (controller
                                        .newSelectedGenders
                                        .isNotEmpty) {
                                      controller.showLikeToMeetError.value =
                                          false;
                                      controller.update();
                                    } else {
                                      controller.showLikeToMeetError.value =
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
                                              controller.newSelectedGenders
                                                  .contains(likeToMeetModel)
                                              ? customColors
                                                    .customTextFieldActiveBorderColor!
                                              : customColors
                                                    .customTextFieldBorderColor!,
                                        ),
                                      ),
                                      color:
                                          controller.newSelectedGenders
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
                                                  controller.newSelectedGenders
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
                                                          .newSelectedGenders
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
                                                  controller.newSelectedGenders
                                                      .contains(likeToMeetModel)
                                                  ? customColors
                                                        .onBoardTitleColor!
                                                  : Colors.transparent,
                                            ),
                                            child:
                                                controller.newSelectedGenders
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
                            if (controller.showLikeToMeetError.value) {
                            } else {
                              controller.updateProfile.value = true;
                              controller.update();
                              UserDataModel? userDataModel = await controller
                                  .authenticationAPIRepository
                                  .updateProfileModelRepo(
                                    context: context,
                                    updateProfileRequestModel: {
                                      "preferred_meeting_gender":
                                          controller.newSelectedGenders,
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
