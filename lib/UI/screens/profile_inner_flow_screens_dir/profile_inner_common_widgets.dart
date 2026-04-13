import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../common_widgets/common_inkwell_button.dart';
import '../../common_widgets/neho_app_theme.dart';

class NehoSelectableOptionsSection extends StatelessWidget {
  final String title;
  final String description;
  final List<String> options;

  /// selected items (single or multiple)
  final List<String> selectedList;

  /// callback when user taps option
  final Function(String value) onSelect;

  /// allow multiple selection?
  final bool multiSelect;

  const NehoSelectableOptionsSection({
    super.key,
    required this.title,
    required this.description,
    required this.options,
    required this.selectedList,
    required this.onSelect,
    this.multiSelect = false,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// HEADER TEXT
        SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8),
              CustomBaseTextWidget(
                title: title,
                fontSize: 32,
                fontFamily: FontConstant.archivoBold,
                titleColor: customColors.onBoardTitleColor,
                height: 1.25,
              ),

              CustomBaseTextWidget(
                title: description,
                fontSize: 18,
                fontFamily: FontConstant.archivoRegular,
                titleColor: customColors.onBoardDescColor,
                height: 1.25,
              ),
              SizedBox(height: 8),
            ],
          ),
        ),

        const SizedBox(height: 16),

        /// OPTIONS LIST (SCROLLABLE + AUTO-HEIGHT)
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(options.length, (index) {
                String item = options[index];
                bool isSelected = selectedList.contains(item);

                return CustomInkWell(
                  onTap: () => onSelect(item),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    height: 56,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                        side: BorderSide(
                          color: isSelected ? customColors.customTextFieldActiveBorderColor! : customColors.customTextFieldBorderColor!,
                        ),
                      ),
                      color: isSelected ? customColors.customTextFieldActiveFilledColor! : customColors.selectionInActiveColor!,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          /// Left: Option Text
                          Expanded(
                            child: CustomBaseTextWidget(
                              title: item.tr,
                              titleColor: isSelected ? customColors.onBoardTitleColor : customColors.onBoardDescColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoRegular,
                            ),
                          ),

                          /// Right: Check box
                          multiSelect
                              ? Container(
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
                                )
                              : Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected ? customColors.onBoardTitleColor! : customColors.customTextFieldBorderColor!,
                                      width: isSelected ? 6.0 : 1,
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}


class NehoSelectableList extends StatelessWidget {
  final List<String> options;
  final List<String> selectedList; // always one selected
  final Function(String value) onSelect;
  final bool? showTrailing;

  const NehoSelectableList({
    super.key,
    required this.options,
    required this.selectedList,
    required this.onSelect,
    this.showTrailing,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return SingleChildScrollView(
      child: Column(
        children: List.generate(options.length, (index) {
          final item = options[index];
          final bool isSelected = selectedList.contains(item);

          return CustomInkWell(
            onTap: () => onSelect(item),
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
                color: isSelected
                    ? customColors.customTextFieldActiveFilledColor!
                    : customColors.selectionInActiveColor!,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    /// TEXT
                    Expanded(
                      child: CustomBaseTextWidget(
                        title: item.tr,
                        titleColor: /*isSelected
                            ? */customColors.onBoardTitleColor,
                            // : customColors.onBoardDescColor,
                        fontSize: 16,
                        fontFamily: FontConstant.archivoRegular,
                      ),
                    ),

                    // /// RIGHT → SINGLE SELECT DOT or Icon
                    showTrailing != null  && showTrailing! ?
                      SvgPicture.asset(
                        ImageConstants.nextIcon,
                        colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
                        // colorFilter: leadingIconColor != null
                        //     ? ColorFilter.mode(leadingIconColor!, BlendMode.srcIn)
                        //     : null,
                      ) : _singleCheck(isSelected, customColors),

                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// SINGLE SELECT RADIO STYLE
  Widget _singleCheck(bool isSelected, MyCustomColors customColors) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected
              ? customColors.onBoardTitleColor!
              : customColors.customTextFieldBorderColor!,
          width: isSelected ? 6.0 : 1,
        ),
      ),
    );
  }
}
