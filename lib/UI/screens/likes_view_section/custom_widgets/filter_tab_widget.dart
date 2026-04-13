import 'package:flutter/material.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';

class FilterTabWidget extends StatelessWidget {
  final int selectedIndex;
  final int index;
  final String text;
  final GestureTapCallback onTabTap;

  const FilterTabWidget({
    super.key,
    required this.selectedIndex,
    required this.index,
    required this.text,
    required this.onTabTap,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return CustomInkWell(
      onTap: onTabTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.all(Radius.circular(8)),
          ),
          color: selectedIndex == index
              ? customColors.onBoardTitleColor
              : Colors.transparent,
        ),
        child: CustomBaseTextWidget(
          title: text,
          titleColor: selectedIndex == index
              ? customColors.toggleColor
              : customColors.onBoardTitleColor,
          fontSize: 14,
          fontFamily: FontConstant.archivoMedium,
        ),
      ),
    );
  }
}
