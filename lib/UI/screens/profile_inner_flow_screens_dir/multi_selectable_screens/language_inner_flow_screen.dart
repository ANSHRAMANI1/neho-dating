import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';
import '../../../common_widgets/common_inkwell_button.dart';
import '../../../common_widgets/neho_custom_button.dart';
import '../../../common_widgets/neho_custom_text_form_field.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'multi_selectable_inner_flow_screens__controller.dart';

class LanguageInnerFlowScreen extends GetView<MultiSelectableInnerFLowScreensController> {
  const LanguageInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MultiSelectableInnerFLowScreensController>(
      init: Get.find<MultiSelectableInnerFLowScreensController>(),
      builder: (MultiSelectableInnerFLowScreensController controller) {
        final width = MediaQuery.of(context).size.width;
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return  GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: Material(
            color: customColors.brandColor,

            child: Container(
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
                    alignment: Alignment.centerLeft,
                    width: MediaQuery.of(context).size.width,
                    height: 72,
                    child: NehoCustomGlassEffectButton(
                      onTap: () {
                        Get.back();
                      },
                      imagePath: ImageConstants.backIcon,
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 8),
                        CustomBaseTextWidget(
                          title: AppConstants.language.tr,
                          fontSize: 32,
                          fontFamily: FontConstant.archivoBold,
                          titleColor: customColors.onBoardTitleColor,
                          height: 1.25,
                        ),

                        CustomBaseTextWidget(
                          title: AppConstants.languageDescription.tr,
                          fontSize: 18,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                          height: 1.25,
                        ),
                        SizedBox(height: 8),
                        SizedBox(height: 16),
                        Form(
                          key: controller.languageFormKey,
                          autovalidateMode: controller.nameGenderFormAutoValidateMode.value,
                          child: Column(
                            children: [
                              NehoCustomTextFormField(
                                textEditingController: controller.myLanguage.value,
                                hintText: AppConstants.languageHint.tr,
                                focusNode: controller.myLanguageFocusNode.value,
                                prefixIconPath: ImageConstants.searchIcon,
                                hasFocus: controller.myLanguageFocusNode.value.hasFocus,
                                customValidator: (value) {
                                  if (value != null && value.isNotEmpty) {
                                    return null;
                                  } else {
                                    return AppConstants.enterNameValidText.tr;
                                  }
                                },
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.text,
                              ),
                              SizedBox(height: 24),

                              SizedBox(
                                height: 320,
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: controller.filteredLanguageList.length,
                                  itemBuilder: (context, index) {
                                    final lang = controller.filteredLanguageList[index];
                                    final isSelected = controller.selectedLanguages.contains(lang);

                                    return CustomInkWell(
                                      onTap: () {
                                        controller.toggleLanguageSelection(lang);
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        margin: const EdgeInsets.only(bottom: 10),
                                        height: 56,
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16.0),
                                            side: BorderSide(
                                              color: isSelected
                                                  ? customColors.customTextFieldActiveBorderColor!
                                                  : customColors.customTextFieldBorderColor!,
                                            ),
                                          ),
                                          color: isSelected ? customColors.customTextFieldActiveFilledColor! : customColors.selectionInActiveColor!,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: CustomBaseTextWidget(
                                                  title: lang,
                                                  titleColor: isSelected ? customColors.onBoardTitleColor : customColors.onBoardDescColor,
                                                  fontSize: 16,
                                                  fontFamily: FontConstant.archivoRegular,
                                                ),
                                              ),

                                              /// Checkbox
                                              Container(
                                                width: 20,
                                                height: 20,
                                                decoration: ShapeDecoration(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(4.0),
                                                    side: BorderSide(
                                                      color: isSelected ? customColors.onBoardTitleColor! : customColors.customTextFieldBorderColor!,
                                                    ),
                                                  ),
                                                  color: isSelected ? customColors.onBoardTitleColor! : Colors.transparent,
                                                ),
                                                child: isSelected
                                                    ? Icon(Icons.check, color: customColors.primaryButtonTextColor, size: 16)
                                                    : const SizedBox.shrink(),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),

                  SafeArea(child: Obx(() {
                    return NehoCustomButton(
                      buttonText: AppConstants.saveChanges.tr,
                      loading: controller.updateProfileLoader.value,
                      onCustomButtonTap: () {
                        controller.callUpdateProfileAPI(context: context, updateProfileRequestModel: {"language":controller.selectedLanguages});
                      },
                      isPrimary: true,
                    );
                  }).paddingSymmetric(vertical: 16),),
                ],
              ).paddingSymmetric(horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}
