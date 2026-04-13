import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_profile_screen_dir/chat_profile_widgets.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/validator_constant.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:get/get.dart';

class CosmicBreakdownListWidget extends StatelessWidget {
  final MatchedUserModel matchedUserModel;


  const CosmicBreakdownListWidget({super.key, required this.matchedUserModel});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return GetBuilder<MainHomeSwipeController>(
      // init: MainHomeSwipeController(authenticationAPIRepository: Get.find()),
      builder: (MainHomeSwipeController mainHomeSwipeController) {
        CosmicBreakdown? cosmicBreakdown = matchedUserModel.cosmicBreakdown;

        if (cosmicBreakdown != null) {
          return Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                cosmicBreakdown.aspects != null &&
                        cosmicBreakdown.aspects!.isNotEmpty
                    ? SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.cosmicBreakdownText.tr,
                              fontSize: 20,
                              fontFamily: FontConstant.archivoMedium,
                              titleColor: customColors.onBoardTitleColor,
                            ),
                            SizedBox(height: 16),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              alignment: WrapAlignment.spaceBetween,
                              spacing: 12,
                              runSpacing: 12,
                              children: List<Widget>.generate(
                                matchedUserModel
                                    .cosmicBreakdown!
                                    .aspects!
                                    .length,
                                (aspectIndex) {
                                  Aspect aspectModel = matchedUserModel
                                      .cosmicBreakdown!
                                      .aspects![aspectIndex];
                                  return Container(
                                    width:
                                        (MediaQuery.of(context).size.width -
                                            44) /
                                        2,
                                    padding: const EdgeInsets.all(16),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.all(
                                          Radius.circular(16),
                                        ),
                                      ),
                                      color: customColors
                                          .customTextFieldFilledColor,
                                    ),
                                    child: Column(
                                      children: [
                                        aspectModel.name != null &&
                                                aspectModel.name!.isNotEmpty
                                            ? (aspectModel.name!
                                                          .split(" ")
                                                          .first
                                                          .split("-")
                                                          .length ==
                                                      2
                                                  ? SizedBox(
                                                      width: 74,
                                                      height: 36,
                                                      child: Stack(
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Transform.rotate(
                                                                angle: 6,
                                                                child: Container(
                                                                  width: 36,
                                                                  height: 36,
                                                                  padding:
                                                                      const EdgeInsets.all(
                                                                        6,
                                                                      ),
                                                                  decoration: ShapeDecoration(
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadiusGeometry.all(
                                                                            Radius.circular(
                                                                              8,
                                                                            ),
                                                                          ),
                                                                      side: BorderSide(
                                                                        color: Color(
                                                                          0XFFF9CCFF,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                  child: SvgPicture.asset(
                                                                    "assets/svgs/${aspectModel.name!.split(" ").first.split("-").first.toLowerCase()}_icon.svg",
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 2,
                                                              ),
                                                              Transform.rotate(
                                                                angle: -6,
                                                                child: Container(
                                                                  width: 36,
                                                                  height: 36,
                                                                  padding:
                                                                      const EdgeInsets.all(
                                                                        6,
                                                                      ),
                                                                  decoration: ShapeDecoration(
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadiusGeometry.all(
                                                                            Radius.circular(
                                                                              8,
                                                                            ),
                                                                          ),
                                                                      side: BorderSide(
                                                                        color: Color(
                                                                          0XFFF9CCFF,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                  child: SvgPicture.asset(
                                                                    "assets/svgs/${aspectModel.name!.split(" ").first.split("-").elementAt(1).toLowerCase()}_icon.svg",
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Align(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Container(
                                                              width: 16,
                                                              height: 16,
                                                              decoration:
                                                                  BoxDecoration(
                                                                    color: Color(
                                                                      0XFFEB4CFF,
                                                                    ),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                              child: Center(
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets.all(
                                                                        2.0,
                                                                      ),
                                                                  child: SvgPicture.asset(
                                                                    ImageConstants
                                                                        .swapIcon,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  : Container(
                                                      width: 36,
                                                      height: 36,
                                                      padding:
                                                          const EdgeInsets.all(
                                                            6,
                                                          ),
                                                      decoration: ShapeDecoration(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadiusGeometry.all(
                                                                Radius.circular(
                                                                  8,
                                                                ),
                                                              ),
                                                          side: BorderSide(
                                                            color: Color(
                                                              0XFFF9CCFF,
                                                            ),
                                                          ),
                                                        ),
                                                        color: Colors.white,
                                                      ),
                                                      child: SvgPicture.asset(
                                                        "assets/svgs/${aspectModel.name!.split(" ").first.toLowerCase()}_icon.svg",
                                                      ),
                                                    ))
                                            : Container(),
                                        SizedBox(height: 16),
                                        CustomBaseTextWidget(
                                          title: aspectModel.name,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          fontSize: 14,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                        ),
                                        SizedBox(height: 4),
                                        CustomBaseTextWidget(
                                          title: aspectModel.description,
                                          titleColor:
                                              customColors.onBoardDescColor,
                                          fontSize: 12,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                          maxLine: 1,
                                          textOverflow: TextOverflow.ellipsis,
                                          titleTextAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 16),
                                        Container(
                                          width: double.infinity,
                                          height: 1,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                customColors
                                                    .customTextFieldBorderColor!
                                                    .withValues(alpha: 0),
                                                customColors
                                                    .customTextFieldBorderColor!,
                                                customColors
                                                    .customTextFieldBorderColor!,
                                                customColors
                                                    .customTextFieldBorderColor!
                                                    .withValues(alpha: 0),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 16),
                                        CustomBaseTextWidget(
                                          title: aspectModel.status,
                                          titleColor: customColors.purpuleColor,
                                          fontSize: 14,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                          maxLine: 1,
                                          titleTextAlign: TextAlign.center,
                                          textOverflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: 16),
                          ],
                        ),
                      )
                    : Container(),

                cosmicBreakdown.compatibilityQuote != null &&
                        cosmicBreakdown.compatibilityQuote!.isNotEmpty
                    ? SizedBox(
                        width: double.infinity,
                        child: Column(
                          children: [
                            NehoCustomGlassContainer(
                              width: double.infinity,
                              glassPadding: const EdgeInsets.all(16),
                              borderRadius: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    padding: const EdgeInsets.all(6),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.all(
                                          Radius.circular(8),
                                        ),
                                        side: BorderSide(color: Colors.white),
                                      ),
                                      color: Color(0XFFFBE6FF),
                                    ),
                                    child: SvgPicture.asset(
                                      ImageConstants.quoteIcon,
                                    ),
                                  ),
                                  SizedBox(height: 16),
                                  CustomBaseTextWidget(
                                    title:
                                        "\"${matchedUserModel.cosmicBreakdown!.compatibilityQuote!}\"",
                                    fontSize: 14,
                                    titleColor: customColors.onBoardTitleColor,
                                    titleTextAlign: TextAlign.center,
                                    fontFamily: FontConstant.archivoMedium,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 16),
                          ],
                        ),
                      )
                    : Container(),

                matchedUserModel.numerologyHarmony != null
                    ? SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.numerologyHarmonyText.tr,
                              fontSize: 20,
                              fontFamily: FontConstant.archivoMedium,
                              titleColor: customColors.onBoardTitleColor,
                            ),
                            SizedBox(height: 16),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              alignment: WrapAlignment.spaceBetween,
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                matchedUserModel
                                            .numerologyHarmony!
                                            .currentUser !=
                                        null
                                    ? Container(
                                        width:
                                            (MediaQuery.of(context).size.width -
                                                44) /
                                            2,
                                        padding: const EdgeInsets.all(16),
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.all(
                                                  Radius.circular(16),
                                                ),
                                          ),
                                          color: customColors
                                              .customTextFieldFilledColor,
                                        ),
                                        child: Column(
                                          children: [
                                            Container(
                                              width: 36,
                                              height: 36,
                                              padding: const EdgeInsets.all(6),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(8),
                                                      ),
                                                  side: BorderSide(
                                                    color: Color(0XFFF9CCFF),
                                                  ),
                                                ),
                                                color: Colors.white,
                                                image: DecorationImage(
                                                  image: NetworkImage(
                                                    mainHomeSwipeController
                                                        .storedUserDataModel
                                                        .photosUrl!
                                                        .first,
                                                  ),
                                                  fit: BoxFit.cover,
                                                  alignment:
                                                      Alignment.topCenter,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            CustomBaseTextWidget(
                                              title: matchedUserModel
                                                  .numerologyHarmony!
                                                  .currentUser!
                                                  .name,
                                              titleColor: customColors
                                                  .onBoardTitleColor,
                                              fontSize: 14,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                            ),
                                            SizedBox(height: 4),
                                            CustomBaseTextWidget(
                                              title: matchedUserModel
                                                  .numerologyHarmony!
                                                  .currentUser!
                                                  .trait,
                                              titleColor:
                                                  customColors.onBoardDescColor,
                                              fontSize: 12,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              maxLine: 1,
                                              textOverflow:
                                                  TextOverflow.ellipsis,
                                              titleTextAlign: TextAlign.center,
                                            ),
                                            SizedBox(height: 16),
                                            Container(
                                              width: double.infinity,
                                              height: 1,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    customColors
                                                        .customTextFieldBorderColor!
                                                        .withValues(alpha: 0),
                                                    customColors
                                                        .customTextFieldBorderColor!,
                                                    customColors
                                                        .customTextFieldBorderColor!,
                                                    customColors
                                                        .customTextFieldBorderColor!
                                                        .withValues(alpha: 0),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            CustomBaseTextWidget(
                                              title:
                                                  "${AppConstants.lifePathText.tr}: ${matchedUserModel.numerologyHarmony!.currentUser!.lifePath}",
                                              titleColor:
                                                  customColors.purpuleColor,
                                              fontSize: 14,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              maxLine: 1,
                                              titleTextAlign: TextAlign.center,
                                              textOverflow:
                                                  TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      )
                                    : Container(),
                                matchedUserModel
                                            .numerologyHarmony!
                                            .matchedUser !=
                                        null
                                    ? Container(
                                        width:
                                            (MediaQuery.of(context).size.width -
                                                44) /
                                            2,
                                        padding: const EdgeInsets.all(16),
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.all(
                                                  Radius.circular(16),
                                                ),
                                          ),
                                          color: customColors
                                              .customTextFieldFilledColor,
                                        ),
                                        child: Column(
                                          children: [
                                            Container(
                                              width: 36,
                                              height: 36,
                                              padding: const EdgeInsets.all(6),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(8),
                                                      ),
                                                  side: BorderSide(
                                                    color: Color(0XFFF9CCFF),
                                                  ),
                                                ),
                                                color: Colors.white,
                                                image: DecorationImage(
                                                  image: NetworkImage(
                                                    matchedUserModel
                                                        .photosUrl!
                                                        .first,
                                                  ),
                                                  fit: BoxFit.cover,
                                                  alignment:
                                                      Alignment.topCenter,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            CustomBaseTextWidget(
                                              title: matchedUserModel
                                                  .numerologyHarmony!
                                                  .matchedUser!
                                                  .name,
                                              titleColor: customColors
                                                  .onBoardTitleColor,
                                              fontSize: 14,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                            ),
                                            SizedBox(height: 4),
                                            CustomBaseTextWidget(
                                              title: matchedUserModel
                                                  .numerologyHarmony!
                                                  .matchedUser!
                                                  .trait,
                                              titleColor:
                                                  customColors.onBoardDescColor,
                                              fontSize: 12,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              maxLine: 1,
                                              textOverflow:
                                                  TextOverflow.ellipsis,
                                              titleTextAlign: TextAlign.center,
                                            ),
                                            SizedBox(height: 16),
                                            Container(
                                              width: double.infinity,
                                              height: 1,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    customColors
                                                        .customTextFieldBorderColor!
                                                        .withValues(alpha: 0),
                                                    customColors
                                                        .customTextFieldBorderColor!,
                                                    customColors
                                                        .customTextFieldBorderColor!,
                                                    customColors
                                                        .customTextFieldBorderColor!
                                                        .withValues(alpha: 0),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            CustomBaseTextWidget(
                                              title:
                                                  "${AppConstants.lifePathText.tr}: ${matchedUserModel.numerologyHarmony!.matchedUser!.lifePath}",
                                              titleColor:
                                                  customColors.purpuleColor,
                                              fontSize: 14,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              maxLine: 1,
                                              titleTextAlign: TextAlign.center,
                                              textOverflow:
                                                  TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      )
                                    : Container(),
                              ],
                            ),
                            SizedBox(height: 16),
                          ],
                        ),
                      )
                    : Container(),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12.0),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: CustomInkWell(
                      onTap: () {
                        Future.delayed(const Duration(milliseconds: 150), () {
                          final parentContext = Get.context;
                          if (parentContext != null && parentContext.mounted) {
                            ChatProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                              context: parentContext,
                              height: 640,
                              title: "",
                              child: Builder(
                                builder: (sheetContext) {
                                  return Column(
                                    children: [
                                      SizedBox(
                                        height: 464,
                                        child: SingleChildScrollView(
                                          physics: const BouncingScrollPhysics(),
                                          child: Column(
                                            children: [
                                              const SizedBox(height: 24),
                                              Container(
                                                height: 80,
                                                width: 80,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  image: DecorationImage(
                                                    image: NetworkImage(
                                                      matchedUserModel.profilePicture!,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 16),
                                              CustomBaseTextWidget(
                                                title: "${AppConstants.reportText.tr} ${matchedUserModel.username!}",
                                                titleColor: customColors.onBoardTitleColor,
                                                fontFamily: FontConstant.archivoSemiBold,
                                                fontSize: 24,
                                              ),
                                              const SizedBox(height: 4),
                                              CustomBaseTextWidget(
                                                title: AppConstants.reportSubtitle.tr,
                                                titleColor: customColors.onBoardTitleColor,
                                                fontFamily: FontConstant.archivoRegular,
                                                titleTextAlign: TextAlign.center,
                                                fontSize: 16,
                                              ),
                                              const SizedBox(height: 16),
                                              Obx(() {
                                                return NehoSelectableList(
                                                  options: mainHomeSwipeController.reportsList,
                                                  selectedList: mainHomeSwipeController
                                                      .reportSelected
                                                      .toList(),
                                                  onSelect: (value) {
                                                    mainHomeSwipeController.updateReport(
                                                      value,
                                                      sheetContext,
                                                      matchedUserModel.userId!,
                                                    );
                                                  },
                                                );
                                              }),
                                              NehoCustomTextFormField(
                                                textEditingController: mainHomeSwipeController.reportDes,
                                                hintText: AppConstants.reportsTextHint.tr,
                                                maxLine: 4,
                                                focusNode: mainHomeSwipeController.reportNode,
                                                hasFocus: mainHomeSwipeController.reportNode.hasFocus,
                                                customValidator: (value) {
                                                  return ValidatorConstant.validateName(
                                                    value: value,
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      NehoCustomButton(
                                        color: customColors.redColor,
                                        buttonText: AppConstants.reportText.tr,
                                        titleColor: Colors.white,
                                        isPrimary: true,
                                        onCustomButtonTap: () async {
                                          if (mainHomeSwipeController.messages.value.isEmpty) {
                                            MethodConstants.showCustomToastNotification(
                                              title: AppConstants.invalidText.tr,
                                              message: "Please select a reason",
                                              status: 1,
                                              toastColor: customColors.errorColor!,
                                              context: sheetContext,
                                            );
                                            return;
                                          }
                                          final apiContext = sheetContext;
                                          if (apiContext.mounted) {
                                            log("✅ API Context is mounted - calling report API");
                                            await mainHomeSwipeController.reportUserAPI(
                                              context: apiContext,
                                              userId: matchedUserModel.userId!,cotextPerfect: false,
                                              message: "${mainHomeSwipeController.messages.value} ${mainHomeSwipeController.reportDes.text.isNotEmpty ? mainHomeSwipeController.reportDes.text : ''}",
                                              customColors: customColors,
                                            );
                                            if (mainHomeSwipeController.reportSuccess.value==true && sheetContext.mounted) {

                                              MethodConstants.showCustomToastNotification(
                                                title: AppConstants.successText.tr,
                                                message: mainHomeSwipeController.reportResponse.value,
                                                status: 0,
                                                toastColor: customColors.successColor!,
                                                context: sheetContext,
                                              );
                                              Navigator.of(sheetContext).pop();
                                              return;
                                            }else{
                                              if(sheetContext.mounted) {
                                                MethodConstants.showCustomToastNotification(
                                                  title: AppConstants.invalidText.tr,
                                                  message: mainHomeSwipeController.reportResponse.value,
                                                  status: 1,
                                                  toastColor: customColors.errorColor!,
                                                  context: sheetContext,
                                                );
                                                Navigator.of(sheetContext).pop();
                                                return;
                                              }

                                            }
                                          } else {
                                            log("❌ API Context not mounted!");
                                          }
                                        },
                                      ),
                                    ],
                                  );
                                },
                              ),
                            );
                          } else {
                            log("❌ Parent context not available or not mounted");
                          }
                        });
                      },
                      child: CustomBaseTextWidget(
                        title: AppConstants.reportText.tr,
                        titleColor: customColors.errorColor,
                        underline: true,
                        underlineColor: customColors.errorColor,
                        titleTextAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 60),
              ],
            ),
          );
        } else {
          return Container(
            height: 600,
          );
        }
      },
    );
  }

  String getDimensionIllustration({String? name}) {
    if (name != null) {
      if (name == "Energy Alignment") {
        return ImageConstants.energyAlignmentIcon;
      } else if (name == "Magnetic Connection") {
        return ImageConstants.magneticConnectionIcon;
      } else if (name == "Cosmic Timing") {
        return ImageConstants.cosmicTimingIcon;
      } else if (name == "Passion & Intimacy") {
        return ImageConstants.passionIntimacyIcon;
      } else if (name == "Mind Harmony") {
        return ImageConstants.mindHarmonyIcon;
      } else if (name == "Life Rhythms") {
        return ImageConstants.lifeRhythmsIcon;
      } else if (name == "Heart Sync") {
        return ImageConstants.heartSyncIcon;
      } else if (name == "Wellness & Vitality") {
        return ImageConstants.wellnessVitalityIcon;
      } else {
        return ImageConstants.energyAlignmentIcon;
      }
    } else {
      return ImageConstants.energyAlignmentIcon;
    }
  }

  Color getColorPercentWise({
    required int percentage,
    required BuildContext context,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    if (percentage <= 33) {
      return customColors.errorColor!;
    } else if (percentage > 33 && percentage < 66) {
      return customColors.warningColor!;
    } else if (percentage >= 66) {
      return customColors.successColor!;
    } else {
      return Colors.transparent;
    }
  }
}
