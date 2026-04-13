import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/align_energy_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/birth_details_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/brings_to_neho_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/distance_select_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/height_select_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/hoping_find_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/images_add_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/kids_family_plan_select_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/lifestyle_habits_select_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/name_gender_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/opening_move_question_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/things_really_like_select_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/value_of_person_select_person.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_widgets/would_like_meet_screen.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class ProfileSetupMainScreen extends GetView<ProfileSetupMainController> {
  const ProfileSetupMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileSetupMainController>(
      init: ProfileSetupMainController(authenticationAPIRepository: Get.find()),
      builder: (ProfileSetupMainController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: controller.getPageIndexLoader.value
              ? Center(child: CircularProgressIndicator())
              : CustomInkWell(
                  onTap: MediaQuery.of(context).viewInsets.bottom > 0
                      ? () {
                          FocusScope.of(context).unfocus();
                        }
                      : null,
                  child: Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          Theme.of(context).brightness ==
                                  Brightness.light
                              ? ImageConstants.noiseBgLight
                              : ImageConstants.noiseBgDark,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).padding.top,
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: 72,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Visibility(
                                      visible:
                                          !(controller.fromSplash.value) ||
                                          controller.currentPageIndex.value > 0,
                                      child: NehoCustomGlassEffectButton(
                                        onTap: controller.onPreviousButtonTap,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Container(
                                      width:
                                          MediaQuery.of(context).size.width -
                                          80,
                                      height: 16,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(8.0),
                                          ),
                                        ),
                                        color: Color(0XFFFEF3FF),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          AnimatedContainer(
                                            duration: Duration(
                                              milliseconds: 300,
                                            ),
                                            curve: Curves.easeInOut,
                                            height: 16,
                                            width:
                                                controller
                                                        .currentPageIndex
                                                        .value ==
                                                    0
                                                ? 16
                                                : (((MediaQuery.of(
                                                                context,
                                                              ).size.width -
                                                              80) *
                                                          (controller
                                                                  .currentPageIndex
                                                                  .value +
                                                              1)) /
                                                      14),
                                            decoration: ShapeDecoration(
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(8),
                                                ),
                                              ),
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0XFFF7A3FF),
                                                  Color(0XFFEB4CFF),
                                                ],
                                              ),
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerRight,
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  2.0,
                                                ),
                                                child: RotationTransition(
                                                  turns: controller
                                                      .rotationAnimation,
                                                  child: SvgPicture.asset(
                                                    ImageConstants
                                                        .progressStarIcon,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * 0.7,
                            child: PageView(
                              physics: NeverScrollableScrollPhysics(),
                              controller: controller.profileController.value,
                              onPageChanged: (page) {
                                controller.currentPageIndex.value = page;
                                controller.update();
                              },
                              children: [
                                NameGenderScreen(),
                                BirthDetailsScreen(),
                                BringsToNehoScreen(),
                                WouldLikeMeetScreen(),
                                DistanceSelectScreen(),
                                HopingFindScreen(),
                                HeightSelectScreen(),
                                ThingsReallyLikeSelectScreen(),
                                ValueOfPersonSelectPerson(),
                                LifestyleHabitsSelectScreen(),
                                KidsFamilyPlanSelectScreen(),
                                ImagesAddScreen(),
                                OpeningMoveQuestionScreen(),
                                AlignEnergyScreen(),
                              ],
                            ),
                          ),
                        ),
                        if(controller.currentPageIndex.value == 13)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),

                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: (){
                                  controller.isAgree.value = !controller.isAgree.value;
                                  controller.update();
                                },
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                      side: BorderSide(
                                        color: controller.isAgree.value ? customColors.onBoardTitleColor! : customColors.customTextFieldBorderColor!,
                                      ),
                                    ),
                                    color: controller.isAgree.value ? customColors.onBoardTitleColor! : Colors.transparent,
                                  ),
                                  child: controller.isAgree.value
                                      ? Icon(Icons.check, color: customColors.primaryButtonTextColor, size: 16)
                                      : const SizedBox.shrink(),
                                ),
                              ),
                              SizedBox(width: 12,),
                              Expanded(
                                child: RichText(
                                  text: TextSpan(
                                    text: 'I agree ',
                                    // base text
                                    style: TextStyle(
                                      color: customColors.onBoardDescColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: "terms and conditions ",
                                        style: TextStyle(
                                          color:
                                          customColors.onBoardTitleColor,
                                          fontSize: 14,
                                          fontFamily:
                                          FontConstant.archivoMedium,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "and facility usage guidelines",
                                        style: TextStyle(
                                          color:
                                          customColors.onBoardDescColor,
                                          fontSize: 14,
                                          fontFamily:
                                          FontConstant.archivoMedium,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: MediaQuery.of(context).viewInsets.bottom > 0
                              ? Container()
                              : controller.currentPageIndex.value == 7 &&
                                    controller.selectedThingsLikeIndex.length <
                                        5
                              ? Container(
                                  width: double.infinity,
                                  height: 56,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(
                                        Radius.circular(16),
                                      ),
                                    ),
                                    color:
                                        customColors.customTextFieldBorderColor,
                                  ),
                                  child: Center(
                                    child: CustomBaseTextWidget(
                                      title:
                                          "0${controller.selectedThingsLikeIndex.length}/05 ${AppConstants.selectedText.tr}",
                                      titleColor: customColors.onBoardDescColor,
                                    ),
                                  ),
                                )
                              : controller.currentPageIndex.value == 8 &&
                                    controller.selectedValuePersonIndex.length <
                                        3
                              ? Container(
                                  width: double.infinity,
                                  height: 56,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(
                                        Radius.circular(16),
                                      ),
                                    ),
                                    color:
                                        customColors.customTextFieldBorderColor,
                                  ),
                                  child: Center(
                                    child: CustomBaseTextWidget(
                                      title:
                                          "0${controller.selectedValuePersonIndex.length}/03 ${AppConstants.selectedText.tr}",
                                      titleColor: customColors.onBoardDescColor,
                                    ),
                                  ),
                                )
                              : controller.currentPageIndex.value == 11 &&
                                        controller.imagePathList
                                            .where(
                                              (element) => element.isNotEmpty,
                                            )
                                            .toList()
                                            .isEmpty ||
                                    (controller.imagePathList
                                        .where((element) => element.isNotEmpty)
                                        .toList()
                                        .where(
                                          (path) =>
                                              !(path.startsWith("https:")),
                                        )
                                        .toList()
                                        .isNotEmpty)
                              ? Container(
                                  width: double.infinity,
                                  height: 56,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(
                                        Radius.circular(16),
                                      ),
                                    ),
                                    color:
                                        customColors.customTextFieldBorderColor,
                                  ),
                                  child: Center(
                                    child: CustomBaseTextWidget(
                                      title:
                                          "0${controller.imagePathList.where((element) => element.isNotEmpty).toList().length}/01 ${AppConstants.addedText.tr}",
                                      titleColor: customColors.onBoardDescColor,
                                    ),
                                  ),
                                )
                              : controller.currentPageIndex.value == 1 &&
                                    controller.bottomSheetOpen.value
                              ? Container()
                              : NehoCustomButton(
                                  buttonText:
                                      controller.currentPageIndex.value == 13
                                      ? AppConstants.alignEnergyText.tr
                                      : AppConstants.nextText.tr,
                                  isPrimary: true,
                                  color: (!controller.isAgree.value && controller.currentPageIndex.value == 13) ?
                                  customColors.customTextFieldBorderColor : customColors.primaryButtonBgColor,

                                  loading: controller.callAPILoader.value,
                                  onCustomButtonTap:
                                      controller.callAPILoader.value || (!controller.isAgree.value && controller.currentPageIndex.value == 13)
                                      ? () {}
                                      : () {
                                          controller.onNextButtonTap(
                                            context: context,
                                          );
                                        },
                                ),
                        ),
                        controller.currentPageIndex.value == 11
                            ? CustomInkWell (
                                child: Container(
                                  padding: const EdgeInsets.all(16.0),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    border: BoxBorder.fromSTEB(
                                      top: BorderSide(
                                        color: customColors
                                            .customTextFieldBorderColor!,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      NehoCustomGlassEffectButton(
                                        onTap: () {},
                                        imagePath: ImageConstants.tipsStarIcon,
                                        iconColor: customColors
                                            .customTextFieldActiveBorderColor,
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: CustomBaseTextWidget(
                                          title: AppConstants
                                              .photoTipsTitleText
                                              .tr,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          fontSize: 16,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      CustomInkWell(
                                        child: SvgPicture.asset(
                                          ImageConstants.tapForwardArrow,
                                          colorFilter: ColorFilter.mode(
                                            customColors.onBoardTitleColor!,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        onTap: () {},
                                      ),
                                    ],
                                  ),
                                ),
                                onTap: () {
                                  controller.showAddPhotoTipsBottomSheet(
                                    context: context,
                                  );
                                },
                              )
                            : Container(),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
