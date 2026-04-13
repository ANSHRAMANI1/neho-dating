import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/check_compatibility_partner_section/check_compatibility_partner_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/search_users_response_model.dart';

class CheckCompatibilityPartnerScreen
    extends GetView<CheckCompatibilityPartnerController> {
  const CheckCompatibilityPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckCompatibilityPartnerController>(
      init: CheckCompatibilityPartnerController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (CheckCompatibilityPartnerController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: Scaffold(
            backgroundColor: customColors.brandColor,
            body: CustomInkWell(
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
                        SizedBox(height: MediaQuery.of(context).padding.top),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 72,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                NehoCustomGlassEffectButton(
                                  onTap: () {
                                    Get.back();
                                  },
                                ),
                                SizedBox(width: 8),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 8.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomBaseTextWidget(
                                      title: AppConstants
                                          .checkCompatibilityPartnerText
                                          .tr,
                                      fontSize: 32,
                                      fontFamily: FontConstant.archivoBold,
                                      titleColor: customColors.onBoardTitleColor,
                                      height: 1.25,
                                    ),
                                    CustomBaseTextWidget(
                                      title: AppConstants
                                          .checkCompatibilityPartnerDescText
                                          .tr,
                                      fontSize: 18,
                                      fontFamily: FontConstant.archivoRegular,
                                      titleColor: customColors.onBoardDescColor,
                                      height: 1.25,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomBaseTextWidget(
                                    title:
                                        AppConstants.searchForPartnerTitleText.tr,
                                    titleColor: customColors.onBoardTitleColor,
                                    fontSize: 16,
                                    fontFamily: FontConstant.archivoMedium,
                                  ),
                                  SizedBox(height: 8),
                                  NehoCustomTextFormField(
                                    textEditingController:
                                        controller.searchUserController.value,
                                    hasFocus:
                                        controller.searchFocusNode.value.hasFocus,
                                    focusNode: controller.searchFocusNode.value,
                                    hintText: AppConstants.searchPartnerHint.tr,
                                    prefixIconPath: ImageConstants.searchUserIcon,
                                    suffixIconPath: controller.showCloseIcon.value
                                        ? ImageConstants.closeIcon
                                        : null,
                                    suffixIconTap: () {
                                      controller.searchUserController.value
                                          .clear();
                                      controller.showCloseIcon.value = false;
                                      controller.searchUserModelList.clear();
                                      controller.update();
                                    },
                                    onTextChanged: (value) {
                                      if (value.isNotEmpty) {
                                        controller.showCloseIcon.value = true;
                                        controller.update();
                                        if (value.length > 1) {
                                          controller.getSearchResultResponse(
                                            query: value,
                                          );
                                        } else {
                                          controller.searchUserModelList.clear();
                                          controller.update();
                                        }
                                      } else {
                                        controller.showCloseIcon.value = false;
                                        controller.update();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                child: controller.noDataFound.value
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            ImageConstants.noUserFoundIcon,
                                          ),
                                          Column(
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .userNotFoundTitleText
                                                    .tr,
                                                fontSize: 24,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                                fontFamily:
                                                    FontConstant.archivoSemiBold,
                                                titleTextAlign: TextAlign.center,
                                              ),
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .userNotFoundDescText
                                                    .tr,
                                                fontSize: 16,
                                                titleColor:
                                                    customColors.onBoardDescColor,
                                                fontFamily:
                                                    FontConstant.archivoRegular,
                                                titleTextAlign: TextAlign.center,
                                              ),
                                            ],
                                          ),
                                        ],
                                      )
                                    : controller.apiCallLoader.value
                                    ? Center(child: CircularProgressIndicator())
                                    : Column(
                                        children: List<Widget>.generate(
                                          controller.searchUserModelList.length,
                                          (index) {
                                            SearchUserModel searchUserModel =
                                                controller
                                                    .searchUserModelList[index];
                                            return CustomInkWell(
                                              onTap: () {
                                                Get.toNamed(RoutesConstants.cosmicCompatibilityManualScreen, arguments: searchUserModel.userId);
                                              },
                                              child: Container(
                                                width: double.infinity,
                                                padding: const EdgeInsets.symmetric(
                                                  vertical: 12,
                                                  horizontal: 16,
                                                ),
                                                child: Row(
                                                  children: [
                                                    CachedNetworkImage(
                                                      key: ValueKey(
                                                        searchUserModel
                                                            .profilePicture,
                                                      ),
                                                      cacheManager:
                                                          CachedNetworkImageProvider
                                                              .defaultCacheManager,
                                                      useOldImageOnUrlChange: true,
                                                      width: 44,
                                                      height: 44,
                                                      imageUrl: searchUserModel
                                                          .profilePicture!,
                                                      imageBuilder:
                                                          (
                                                            context,
                                                            imageProvider,
                                                          ) => Container(
                                                            width: 44,
                                                            height: 44,
                                                            decoration: ShapeDecoration(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadiusGeometry.all(
                                                                      Radius.circular(
                                                                        8,
                                                                      ),
                                                                    ),
                                                              ),
                                                              image: DecorationImage(
                                                                image:
                                                                    imageProvider,
                                                                fit: BoxFit.cover,
                                                              ),
                                                            ),
                                                          ),
                                                      placeholder: (context, url) => Container(
                                                        width: 44,
                                                        height: 44,
                                                        decoration: ShapeDecoration(
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadiusGeometry.all(
                                                                  Radius.circular(
                                                                    8,
                                                                  ),
                                                                ),
                                                            side: BorderSide(
                                                              color: customColors
                                                                  .onBoardDescColor!,
                                                            ),
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child:
                                                              CircularProgressIndicator(),
                                                        ),
                                                      ),
                                                      errorWidget: (context, url, error) => Container(
                                                        width: 44,
                                                        height: 44,
                                                        decoration: ShapeDecoration(
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadiusGeometry.all(
                                                                  Radius.circular(
                                                                    8,
                                                                  ),
                                                                ),
                                                            side: BorderSide(
                                                              color: customColors
                                                                  .onBoardDescColor!,
                                                            ),
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child:
                                                              CircularProgressIndicator(),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 12,
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomBaseTextWidget(
                                                            title: searchUserModel
                                                                .name,
                                                            titleColor: customColors
                                                                .onBoardTitleColor,
                                                            fontSize: 16,
                                                            fontFamily: FontConstant
                                                                .archivoMedium,
                                                          ),
                                                          SizedBox(height: 4),
                                                          CustomBaseTextWidget(
                                                            title:
                                                                "@${searchUserModel.username!}",
                                                            titleColor: customColors
                                                                .onBoardDescColor,
                                                            fontSize: 16,
                                                            fontFamily: FontConstant
                                                                .archivoRegular,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: MediaQuery.of(context).viewInsets.bottom > 0
                          ? Container()
                          : NehoCustomButton(
                              buttonText:
                                  AppConstants.enterPartnerManuallyText.tr,
                              isPrimary: true,
                              onCustomButtonTap: () {
                                Get.toNamed(
                                  RoutesConstants.enterManualPartnerScreen,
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
      },
    );
  }
}
