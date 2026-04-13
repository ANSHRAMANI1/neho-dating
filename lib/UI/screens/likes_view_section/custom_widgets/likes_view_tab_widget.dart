import 'package:flutter/material.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';

class LikesViewTabWidget extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final String text;
  final GestureTapCallback onTabTap;

  const LikesViewTabWidget({
    super.key,
    required this.index,
    required this.onTabTap,
    required this.selectedIndex,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Expanded(
      child: CustomInkWell(
        onTap: onTabTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
            ),
            color: selectedIndex == index
                ? customColors.onBoardTitleColor
                : Colors.transparent,
          ),
          height: 36,
          child: Center(
            child: CustomBaseTextWidget(
              title: text,
              titleColor: selectedIndex == index
                  ? customColors.toggleColor
                  : customColors.onBoardTitleColor,
              fontSize: 14,
              fontFamily: FontConstant.archivoMedium,
            ),
          ),
        ),
      ),
    );
  }
}
